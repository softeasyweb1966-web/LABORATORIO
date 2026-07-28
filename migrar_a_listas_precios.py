"""
Crea las tablas listas_precios y listas_precios_items,
luego migra los datos existentes de tarifas_clientes hacia listas_precios_items.

Cada cliente con tarifas propias se convierte en una lista de precios.
Clientes que compartan tarifas idénticas podrán unificarse manualmente después.

Ejecutar: venv\Scripts\python migrar_a_listas_precios.py
"""
from app import create_app, db
from app.models import Cliente, TarifaCliente, ListaPrecio, ListaPrecioItem
from sqlalchemy import text

app = create_app()

with app.app_context():
    print('Creando tablas nuevas...')
    db.create_all()

    # Agregar columna lista_precio_id si no existe
    try:
        db.session.execute(text(
            'ALTER TABLE clientes ADD COLUMN lista_precio_id INTEGER REFERENCES listas_precios(id)'
        ))
        db.session.commit()
        print('✓ Columna lista_precio_id agregada a clientes.')
    except Exception as e:
        db.session.rollback()
        print(f'  (lista_precio_id ya existe: {e})')

    print('\nMigrando tarifas de clientes a listas de precios...\n')

    clientes = Cliente.query.order_by(Cliente.id).all()

    for cliente in clientes:
        tarifas = TarifaCliente.query.filter_by(cliente_id=cliente.id).all()
        if not tarifas:
            print(f'  ⚠  {cliente.codigo} — Sin tarifas, omitido.')
            continue

        # Código de la lista = código del cliente
        codigo_lista = cliente.codigo
        nombre_lista = cliente.codigo_tarifa or cliente.nombre

        # Crear lista de precios
        lista = ListaPrecio.query.filter_by(codigo=codigo_lista).first()
        if not lista:
            lista = ListaPrecio(
                codigo=codigo_lista,
                nombre=nombre_lista,
                descripcion=f'Lista importada desde {nombre_lista}',
                estado=True
            )
            db.session.add(lista)
            db.session.flush()

        # Migrar ítems
        items_ok = 0
        for t in tarifas:
            existe = ListaPrecioItem.query.filter_by(
                lista_id=lista.id, cups_codigo=t.cups_codigo).first()
            if not existe:
                item = ListaPrecioItem(
                    lista_id=lista.id,
                    cups_codigo=t.cups_codigo,
                    valor=t.valor
                )
                db.session.add(item)
                items_ok += 1

        # Vincular cliente con su lista
        cliente.lista_precio_id = lista.id
        db.session.commit()

        print(f'  ✓  {cliente.codigo:8s} | {nombre_lista[:35]:35s} | {items_ok} ítems migrados')

    # Resumen
    total_listas = ListaPrecio.query.count()
    total_items  = ListaPrecioItem.query.count()
    print(f'\n✅ Migración completada.')
    print(f'   Listas de precios: {total_listas}')
    print(f'   Ítems totales:     {total_items}')
    print(f'\n   Las tarifas originales en tarifas_clientes se conservan.')
