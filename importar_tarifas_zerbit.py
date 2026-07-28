"""
Importador de tarifas desde: zerbit/TARIFAS ZERBIT.xlsx
Cada hoja del Excel = un cliente con su tarifa asignada.

Ejecutar: venv\Scripts\python importar_tarifas_zerbit.py

Lo que hace:
  1. Lee todas las hojas del Excel
  2. Consolida todos los CUPS únicos y los crea en la tabla cups (si no existen)
  3. Crea cada hoja como un cliente en la tabla clientes (si no existe)
  4. Crea las tarifas individuales en tarifas_clientes
  5. Asigna codigo_tarifa al cliente con el nombre de la hoja
"""

import openpyxl
from app import create_app, db
from app.models import Cups, Cliente, TarifaCliente

ARCHIVO = 'zerbit/TARIFAS ZERBIT.xlsx'

# Mapeo: nombre de hoja -> código y nombre del cliente
CLIENTES_MAP = {
    'tarifa afa':              ('CLI001', 'AFA'),
    'COLSANITAS':              ('CLI002', 'COLSANITAS'),
    'COLMENA':                 ('CLI003', 'COLMENA'),
    'MAPHRE':                  ('CLI004', 'MAPFRE'),
    'CREDITO BOLIVAR':         ('CLI005', 'CRÉDITO BOLÍVAR'),
    'TARIFA PARTICULAR':       ('CLI006', 'PARTICULAR'),
    'TARIFA PVL':              ('CLI007', 'PVL'),
    'TARIFA SUPORT AN SERVICE':('CLI008', 'SUPORT AN SERVICE'),
    'TARIFA BOLIVAR POLIZA':   ('CLI009', 'BOLÍVAR PÓLIZA'),
}


def leer_hoja(ws):
    """Lee filas de una hoja, detecta automáticamente las columnas correctas."""
    filas = []
    for row in ws.iter_rows(values_only=True):
        # Saltar filas de encabezado (cuando la primera celda es texto)
        if row[0] is None:
            continue
        if isinstance(row[0], str) and not row[0].strip().lstrip('-').isdigit():
            continue  # encabezado tipo 'Cups_Codigo', 'CUPS', etc.

        # Detectar columnas: buscar (código_int, descripcion_str, valor_numeric)
        codigo = None
        descripcion = None
        valor = None

        # Intentar columna 0=código, 1=descripción, 2 o 3=valor
        try:
            codigo_raw = row[0]
            if codigo_raw is not None:
                codigo = str(int(float(str(codigo_raw)))).strip()
        except (ValueError, TypeError):
            continue

        # Descripción: columna 1
        if len(row) > 1 and row[1] is not None:
            descripcion = str(row[1]).strip()

        # Valor: buscar en columnas 2 y 3
        for col_idx in [2, 3]:
            if len(row) > col_idx and row[col_idx] is not None:
                try:
                    v = float(row[col_idx])
                    if v > 0:
                        valor = v
                        break
                except (ValueError, TypeError):
                    pass

        if codigo and descripcion and valor is not None:
            filas.append((codigo, descripcion, round(valor, 2)))

    return filas


def main():
    app = create_app()
    with app.app_context():
        print(f'\nLeyendo: {ARCHIVO}')
        wb = openpyxl.load_workbook(ARCHIVO, read_only=True, data_only=True)

        # ── PASO 1: Recopilar todos los CUPS únicos de todas las hojas ──────
        print('\n[1/3] Recopilando CUPS...')
        todos_cups = {}  # codigo -> (descripcion, max_valor)
        hojas_data = {}

        for nombre_hoja in wb.sheetnames:
            ws = wb[nombre_hoja]
            filas = leer_hoja(ws)
            hojas_data[nombre_hoja] = filas
            for codigo, desc, valor in filas:
                if codigo not in todos_cups:
                    todos_cups[codigo] = (desc, valor)
                else:
                    # Conservar la descripción más larga y el valor más alto
                    desc_actual, val_actual = todos_cups[codigo]
                    nueva_desc = desc if len(desc) > len(desc_actual) else desc_actual
                    todos_cups[codigo] = (nueva_desc, max(val_actual, valor))

        print(f'   CUPS únicos encontrados: {len(todos_cups)}')

        # ── PASO 2: Crear/actualizar CUPS en la BD ──────────────────────────
        print('\n[2/3] Creando CUPS en la base de datos...')
        cups_nuevos = 0
        cups_existentes = 0

        for codigo, (descripcion, valor) in todos_cups.items():
            cups_existente = Cups.query.get(codigo)
            if cups_existente is None:
                # Detectar si es transporte (código 890105 es el típico de domicilio)
                es_transporte = codigo in ('890105',) or 'DOMICILIO' in descripcion.upper()
                c = Cups(
                    codigo=codigo,
                    descripcion=descripcion,
                    valor=valor,
                    es_transporte=es_transporte,
                    estado=True
                )
                db.session.add(c)
                cups_nuevos += 1
            else:
                cups_existentes += 1

        db.session.commit()
        print(f'   Creados: {cups_nuevos} | Ya existían: {cups_existentes}')

        # ── PASO 3: Crear clientes y sus tarifas ────────────────────────────
        print('\n[3/3] Creando clientes y tarifas...')

        for nombre_hoja in wb.sheetnames:
            filas = hojas_data.get(nombre_hoja, [])
            if not filas:
                print(f'   ⚠  [{nombre_hoja}] Sin datos, omitida.')
                continue

            # Datos del cliente
            if nombre_hoja in CLIENTES_MAP:
                codigo_cli, nombre_cli = CLIENTES_MAP[nombre_hoja]
            else:
                codigo_cli = f'CLI{wb.sheetnames.index(nombre_hoja)+1:03d}'
                nombre_cli = nombre_hoja

            # Buscar o crear cliente
            cliente = Cliente.query.filter_by(codigo=codigo_cli).first()
            if cliente is None:
                cliente = Cliente(
                    codigo=codigo_cli,
                    nombre=nombre_cli,
                    tipo_identificacion='NIT',
                    codigo_tarifa=nombre_hoja,
                    estado=True
                )
                db.session.add(cliente)
                db.session.flush()  # Para obtener el ID
                accion = 'Creado'
            else:
                cliente.codigo_tarifa = nombre_hoja
                accion = 'Actualizado'

            # Eliminar tarifas previas del cliente
            TarifaCliente.query.filter_by(cliente_id=cliente.id).delete()

            # Crear tarifas
            tarifas_ok = 0
            tarifas_sin_cups = 0
            codigos_vistos = set()

            for codigo_cups, descripcion, valor in filas:
                # Evitar duplicados por CUPS dentro del mismo cliente
                if codigo_cups in codigos_vistos:
                    continue
                codigos_vistos.add(codigo_cups)

                cups_obj = Cups.query.get(codigo_cups)
                if cups_obj:
                    t = TarifaCliente(
                        cliente_id=cliente.id,
                        cups_codigo=codigo_cups,
                        valor=valor
                    )
                    db.session.add(t)
                    tarifas_ok += 1
                else:
                    tarifas_sin_cups += 1

            db.session.commit()
            print(f'   ✓  [{accion}] {nombre_cli:30s} | {tarifas_ok} servicios'
                  + (f' | {tarifas_sin_cups} CUPS no encontrados' if tarifas_sin_cups else ''))

        # ── RESUMEN FINAL ────────────────────────────────────────────────────
        total_cups = Cups.query.count()
        total_clientes = Cliente.query.count()
        total_tarifas = TarifaCliente.query.count()

        print(f'\n✅ Importación completada.')
        print(f'   CUPS en BD:      {total_cups}')
        print(f'   Clientes en BD:  {total_clientes}')
        print(f'   Tarifas en BD:   {total_tarifas}')


if __name__ == '__main__':
    main()
