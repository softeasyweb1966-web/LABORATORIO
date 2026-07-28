# -*- mode: python ; coding: utf-8 -*-
import os

block_cipher = None
base_dir = os.path.dirname(os.path.abspath(SPECPATH))

a = Analysis(
    ['servidor.py'],
    pathex=[base_dir],
    binaries=[],
    datas=[
        ('app/templates', 'app/templates'),
        ('app/static', 'app/static') if os.path.exists(os.path.join(base_dir, 'app/static')) else ('app/templates', 'app/templates'),
        ('.env', '.'),
    ],
    hiddenimports=[
        'app',
        'app.auth',
        'app.auth.routes',
        'app.admin',
        'app.admin.routes',
        'app.main',
        'app.main.routes',
        'app.pacientes',
        'app.pacientes.routes',
        'app.clientes',
        'app.clientes.routes',
        'app.cups',
        'app.cups.routes',
        'app.atenciones',
        'app.atenciones.routes',
        'app.cartera',
        'app.cartera.routes',
        'app.rips',
        'app.rips.routes',
        'app.informes',
        'app.informes.routes',
        'app.listas_precios',
        'app.listas_precios.routes',
        'app.models',
        'psycopg2',
        'psycopg2._psycopg',
        'dotenv',
        'waitress',
        'flask_login',
        'flask_sqlalchemy',
        'flask_wtf',
        'flask_migrate',
        'sqlalchemy',
        'sqlalchemy.dialects.postgresql',
        'sqlalchemy.dialects.postgresql.psycopg2',
        'jinja2',
        'markupsafe',
        'werkzeug',
        'pandas',
        'openpyxl',
        'reportlab',
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=['tkinter', 'matplotlib', 'scipy', 'IPython', 'notebook'],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='LabClinico',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=True,
    icon=None,
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=True,
    upx_exclude=[],
    name='LabClinico',
)
