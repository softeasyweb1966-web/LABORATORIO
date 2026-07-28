"""
Script para crear la base de datos y poblarla con datos iniciales.
Ejecutar: venv\Scripts\python inicializar_bd.py
"""
from app import create_app, db
from app.models import (Usuario, Modulo, Pais, Departamento, Municipio,
                        TipoIdentificacion, TipoUsuarioPaciente, Sexo, FormaPago)

app = create_app()

with app.app_context():
    print('Creando tablas en la base de datos...')
    db.create_all()
    print('✓ Tablas creadas.')

    # ── MÓDULOS DEL SISTEMA ──────────────────────────────────────────────────
    modulos_data = [
        # (codigo, nombre, icono, url, padre_codigo, orden)
        ('admin',       'Administrador',         'bi-gear',               '/admin',             None,        1),
        ('pacientes',   'Pacientes',             'bi-person-heart',       '/pacientes',         None,        2),
        ('clientes',    'Clientes',              'bi-building',           '/clientes',          None,        3),
        ('cups',        'CUPS/Servicios',        'bi-clipboard2-pulse',   '/cups',              None,        4),
        ('atenciones',  'Atenciones',            'bi-clipboard-plus',     '/atenciones',        None,        5),
        ('cartera',     'Cartera',               'bi-receipt',            '/cartera',           None,        6),
        ('rips',        'RIPS',                  'bi-filetype-json',      '/rips',              None,        7),
        ('informes',    'Informes',              'bi-graph-up',           '/informes',          None,        8),
    ]

    for codigo, nombre, icono, url, padre_cod, orden in modulos_data:
        if not Modulo.query.filter_by(codigo=codigo).first():
            m = Modulo(codigo=codigo, nombre=nombre, icono=icono, url=url, orden=orden)
            db.session.add(m)
    db.session.commit()
    print('✓ Módulos creados.')

    # ── USUARIO ADMINISTRADOR ───────────────────────────────────────────────
    if not Usuario.query.filter_by(username='admin').first():
        admin = Usuario(
            username='admin',
            nombre='Administrador',
            email='admin@laboratorio.local',
            rol='admin',
            activo=True
        )
        admin.set_password('Admin2026*')
        db.session.add(admin)
        db.session.commit()
        print('✓ Usuario admin creado. Password: Admin2026*')
    else:
        print('  Usuario admin ya existe.')

    # ── TIPOS DE IDENTIFICACIÓN ─────────────────────────────────────────────
    tipos_id = [
        ('CC',  'Cédula de Ciudadanía'),
        ('TI',  'Tarjeta de Identidad'),
        ('RC',  'Registro Civil'),
        ('CE',  'Cédula de Extranjería'),
        ('PA',  'Pasaporte'),
        ('MS',  'Menor sin identificación'),
        ('AS',  'Adulto sin identificación'),
        ('NIT', 'NIT'),
    ]
    for cod, nom in tipos_id:
        if not TipoIdentificacion.query.filter_by(codigo=cod).first():
            db.session.add(TipoIdentificacion(codigo=cod, nombre=nom))
    db.session.commit()
    print('✓ Tipos de identificación creados.')

    # ── TIPOS DE USUARIO PACIENTE ───────────────────────────────────────────
    tipos_up = [
        ('01', 'Contributivo'),
        ('02', 'Subsidiado'),
        ('03', 'Vinculado'),
        ('04', 'Particular'),
        ('05', 'Otro'),
    ]
    for cod, nom in tipos_up:
        if not TipoUsuarioPaciente.query.filter_by(codigo=cod).first():
            db.session.add(TipoUsuarioPaciente(codigo=cod, nombre=nom))
    db.session.commit()
    print('✓ Tipos de usuario paciente creados.')

    # ── SEXOS ───────────────────────────────────────────────────────────────
    sexos = [('M', 'Masculino'), ('F', 'Femenino'), ('I', 'Indeterminado')]
    for cod, nom in sexos:
        if not Sexo.query.filter_by(codigo=cod).first():
            db.session.add(Sexo(codigo=cod, nombre=nom))
    db.session.commit()
    print('✓ Sexos creados.')

    # ── FORMAS DE PAGO ──────────────────────────────────────────────────────
    formas = [
        ('EFE',  'Efectivo'),
        ('TRAN', 'Transferencia Bancaria'),
        ('TAR',  'Tarjeta Crédito/Débito'),
        ('CHE',  'Cheque'),
        ('CRED', 'Crédito / Empresa'),
    ]
    for cod, nom in formas:
        if not FormaPago.query.filter_by(codigo=cod).first():
            db.session.add(FormaPago(codigo=cod, nombre=nom))
    db.session.commit()
    print('✓ Formas de pago creadas.')

    # ── PAÍS Y DATOS BASE COLOMBIA ──────────────────────────────────────────
    co = Pais.query.filter_by(codigo='CO').first()
    if not co:
        co = Pais(codigo='CO', nombre='Colombia')
        db.session.add(co)
        db.session.commit()
        print('✓ País Colombia creado.')

        # Departamentos principales
        deptos = [
            ('11', 'Bogotá D.C.'),
            ('05', 'Antioquia'),
            ('76', 'Valle del Cauca'),
            ('08', 'Atlántico'),
            ('17', 'Caldas'),
            ('63', 'Quindío'),
            ('66', 'Risaralda'),
            ('19', 'Cauca'),
            ('52', 'Nariño'),
            ('54', 'Norte de Santander'),
            ('68', 'Santander'),
            ('25', 'Cundinamarca'),
            ('15', 'Boyacá'),
            ('73', 'Tolima'),
            ('41', 'Huila'),
        ]
        depto_objs = {}
        for cod, nom in deptos:
            d = Departamento(codigo=cod, nombre=nom, pais_id=co.id)
            db.session.add(d)
            depto_objs[cod] = d
        db.session.commit()

        # Municipios / Localidades de Bogotá
        bogota = depto_objs['11']
        localidades_bogota = [
            ('11001', 'Usaquén'), ('11002', 'Chapinero'), ('11003', 'Santa Fe'),
            ('11004', 'San Cristóbal'), ('11005', 'Usme'), ('11006', 'Tunjuelito'),
            ('11007', 'Bosa'), ('11008', 'Kennedy'), ('11009', 'Fontibón'),
            ('11010', 'Engativá'), ('11011', 'Suba'), ('11012', 'Barrios Unidos'),
            ('11013', 'Teusaquillo'), ('11014', 'Mártires'), ('11015', 'Antonio Nariño'),
            ('11016', 'Puente Aranda'), ('11017', 'Candelaria'), ('11018', 'Rafael Uribe'),
            ('11019', 'Ciudad Bolívar'), ('11020', 'Sumapaz'),
        ]
        for cod, nom in localidades_bogota:
            db.session.add(Municipio(codigo=cod, nombre=nom,
                                     departamento_id=bogota.id, es_localidad=True))

        # Ciudades principales
        ciudades = [
            ('05001', '05', 'Medellín'), ('76001', '76', 'Cali'),
            ('08001', '08', 'Barranquilla'), ('17001', '17', 'Manizales'),
            ('63001', '63', 'Armenia'), ('66001', '66', 'Pereira'),
            ('54001', '54', 'Cúcuta'), ('68001', '68', 'Bucaramanga'),
            ('52001', '52', 'Pasto'), ('41001', '41', 'Neiva'),
            ('73001', '73', 'Ibagué'), ('15001', '15', 'Tunja'),
        ]
        for cod, depto_cod, nom in ciudades:
            if depto_cod in depto_objs:
                db.session.add(Municipio(codigo=cod, nombre=nom,
                                         departamento_id=depto_objs[depto_cod].id))
        db.session.commit()
        print('✓ Departamentos y municipios de Colombia creados.')
    else:
        print('  Datos de Colombia ya existen.')

    print('\n✅ Inicialización completada.')
    print('   URL: http://127.0.0.1:5000')
    print('   Usuario: admin')
    print('   Password: Admin2026*')
