"""
Servidor de producción para el Laboratorio Clínico.
Este archivo se empaqueta con PyInstaller como ejecutable.
"""
import sys
import os
import webbrowser
import threading
import time

# Ajustar path para PyInstaller
if getattr(sys, 'frozen', False):
    # Corriendo como ejecutable empaquetado
    BASE_DIR = os.path.dirname(sys.executable)
    os.environ['FLASK_APP'] = 'run.py'
    os.environ['FLASK_ENV'] = 'production'
    # Buscar .env en el directorio del exe
    env_file = os.path.join(BASE_DIR, '.env')
    if os.path.exists(env_file):
        from dotenv import load_dotenv
        load_dotenv(env_file)
else:
    BASE_DIR = os.path.dirname(os.path.abspath(__file__))
    from dotenv import load_dotenv
    load_dotenv()

# Configurar la variable de entorno de templates si no está
if not os.environ.get('DATABASE_URL'):
    os.environ['DATABASE_URL'] = 'postgresql+psycopg2://postgres:PreventPg2026Local1@127.0.0.1:5432/laboratorio_cli'

from app import create_app

app = create_app()

HOST = '127.0.0.1'
PORT = 5000
URL = f'http://{HOST}:{PORT}'


def abrir_navegador():
    """Espera a que el servidor arranque y abre el navegador."""
    time.sleep(2)
    webbrowser.open(URL)


if __name__ == '__main__':
    print('=' * 50)
    print('  LABORATORIO CLÍNICO - Sistema de Gestión')
    print('=' * 50)
    print(f'  Servidor: {URL}')
    print(f'  Presione Ctrl+C para detener')
    print('=' * 50)

    # Abrir navegador en un hilo separado
    t = threading.Thread(target=abrir_navegador, daemon=True)
    t.start()

    # Correr con waitress si está disponible, sino con werkzeug
    try:
        from waitress import serve
        print('  Motor: Waitress (producción)')
        serve(app, host=HOST, port=PORT, threads=4)
    except ImportError:
        print('  Motor: Werkzeug (desarrollo)')
        app.run(host=HOST, port=PORT, debug=False, use_reloader=False)
