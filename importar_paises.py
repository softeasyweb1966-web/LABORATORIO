"""
Importa/actualiza la tabla de países desde Paises.xlsx.
Ejecutar: venv\Scripts\python importar_paises.py
"""
from pathlib import Path

from openpyxl import load_workbook

from app import create_app, db
from app.models import Pais


ARCHIVO = Path(__file__).with_name('Paises.xlsx')


def _normalizar_codigo(valor):
    texto = str(valor or '').strip()
    return texto.zfill(3) if texto.isdigit() else texto.upper()


def main():
    if not ARCHIVO.exists():
        raise FileNotFoundError(f'No se encontró el archivo: {ARCHIVO}')

    wb = load_workbook(ARCHIVO, read_only=True, data_only=True)
    ws = wb[wb.sheetnames[0]]

    app = create_app()
    creados = 0
    actualizados = 0

    with app.app_context():
        for row in ws.iter_rows(min_row=2, values_only=True):
            codigo, nombre, _inic = row[:3]
            codigo = _normalizar_codigo(codigo)
            nombre = str(nombre or '').strip()

            if not codigo or not nombre:
                continue

            pais = Pais.query.filter_by(codigo=codigo).first()
            if not pais and codigo == '170':
                pais = Pais.query.filter_by(codigo='CO').first()

            if not pais:
                pais = Pais(codigo=codigo, nombre=nombre, estado=True)
                db.session.add(pais)
                creados += 1
            else:
                pais.codigo = codigo
                pais.nombre = nombre
                pais.estado = True
                actualizados += 1

        db.session.commit()

    print(f'Países importados correctamente. Creados: {creados}. Actualizados: {actualizados}.')


if __name__ == '__main__':
    main()
