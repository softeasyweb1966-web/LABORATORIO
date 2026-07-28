"""
Script de backup automático de la base de datos PostgreSQL.
Ejecutar manualmente o programar con el Programador de Tareas de Windows.
Uso: venv\Scripts\python backup_bd.py
"""
import os
import subprocess
import sys
from datetime import datetime
from pathlib import Path
from dotenv import load_dotenv

load_dotenv()

# Configuración
DB_URL = os.environ.get('DATABASE_URL', '')
BACKUP_DIR = Path('backups')
BACKUP_DIR.mkdir(exist_ok=True)

# Extraer datos de la URL
# postgresql+psycopg2://usuario:password@host:puerto/base
try:
    url_clean = DB_URL.replace('postgresql+psycopg2://', '')
    user_pass, rest = url_clean.split('@')
    usuario = user_pass.split(':')[0]
    password = user_pass.split(':')[1]
    host_port, dbname = rest.split('/')
    host = host_port.split(':')[0]
    port = host_port.split(':')[1] if ':' in host_port else '5432'
except Exception as e:
    print(f'Error al parsear DATABASE_URL: {e}')
    sys.exit(1)

timestamp = datetime.now().strftime('%Y%m%d_%H%M%S')
backup_file = BACKUP_DIR / f'backup_{dbname}_{timestamp}.sql'

# Ejecutar pg_dump
env = os.environ.copy()
env['PGPASSWORD'] = password

pg_dump = r'C:\Program Files\PostgreSQL\16\bin\pg_dump.exe'
if not os.path.exists(pg_dump):
    # Buscar en rutas comunes
    for version in ['17', '16', '15', '14', '13']:
        candidate = rf'C:\Program Files\PostgreSQL\{version}\bin\pg_dump.exe'
        if os.path.exists(candidate):
            pg_dump = candidate
            break
    else:
        pg_dump = 'pg_dump'  # Asumir que está en el PATH

cmd = [
    pg_dump,
    '-h', host,
    '-p', port,
    '-U', usuario,
    '-d', dbname,
    '-f', str(backup_file),
    '--format=plain',
    '--no-password'
]

print(f'Iniciando backup de {dbname}...')
print(f'Destino: {backup_file}')

result = subprocess.run(cmd, env=env, capture_output=True, text=True)

if result.returncode == 0:
    size = backup_file.stat().st_size / 1024
    print(f'✅ Backup completado: {backup_file.name} ({size:.1f} KB)')

    # Limpiar backups antiguos (mantener últimos 30)
    backups = sorted(BACKUP_DIR.glob('*.sql'))
    if len(backups) > 30:
        for old in backups[:-30]:
            old.unlink()
            print(f'  Eliminado backup antiguo: {old.name}')
else:
    print(f'❌ Error en backup: {result.stderr}')
    sys.exit(1)
