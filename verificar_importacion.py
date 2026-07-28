from app import create_app, db
from app.models import Cliente, Cups, TarifaCliente

app = create_app()
with app.app_context():
    print('Clientes importados:')
    for c in Cliente.query.order_by(Cliente.codigo).all():
        n = TarifaCliente.query.filter_by(cliente_id=c.id).count()
        tarifa = c.codigo_tarifa or '—'
        print(f'  {c.codigo} | {c.nombre[:35]:35s} | {tarifa[:25]:25s} | {n} servicios')
    print(f'\nTotal CUPS en BD: {Cups.query.count()}')
    trans = Cups.query.filter_by(es_transporte=True).all()
    print('CUPS de transporte:')
    for t in trans:
        print(f'  {t.codigo} - {t.descripcion}')
