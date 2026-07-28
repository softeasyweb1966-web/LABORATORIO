"""
Actualiza los códigos de los clientes usando las primeras 6 letras del nombre.
Ejecutar: venv\Scripts\python actualizar_codigos_clientes.py
"""
import unicodedata
from app import create_app, db
from app.models import Cliente


def codigo_desde_nombre(nombre, usados):
    """Genera código de 6 letras desde el nombre, sin tildes ni espacios."""
    # Quitar tildes y caracteres especiales
    nfkd = unicodedata.normalize('NFKD', nombre.upper())
    limpio = ''.join(c for c in nfkd if not unicodedata.combining(c))
    # Solo letras y números
    solo_alfanum = ''.join(c for c in limpio if c.isalnum())
    base = solo_alfanum[:6]

    # Si ya existe, agregar sufijo numérico
    candidato = base
    sufijo = 1
    while candidato in usados:
        candidato = base[:5] + str(sufijo)
        sufijo += 1
    return candidato


app = create_app()
with app.app_context():
    clientes = Cliente.query.order_by(Cliente.id).all()
    usados = set()
    print('Actualizando códigos de clientes:\n')

    for c in clientes:
        nuevo_codigo = codigo_desde_nombre(c.nombre, usados)
        usados.add(nuevo_codigo)
        print(f'  {c.codigo:10s}  →  {nuevo_codigo:10s}  | {c.nombre}')
        c.codigo = nuevo_codigo

    db.session.commit()
    print('\n✅ Códigos actualizados correctamente.')
