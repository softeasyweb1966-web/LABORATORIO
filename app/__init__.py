from flask import Flask
from flask_sqlalchemy import SQLAlchemy
from flask_login import LoginManager
from flask_migrate import Migrate
from flask_wtf.csrf import CSRFProtect
from dotenv import load_dotenv
import os

load_dotenv()

db = SQLAlchemy()
login_manager = LoginManager()
migrate = Migrate()
csrf = CSRFProtect()


def create_app():
    app = Flask(__name__)

    # Configuración
    app.config['SECRET_KEY'] = os.environ.get('SECRET_KEY', 'dev-secret-key')
    app.config['SQLALCHEMY_DATABASE_URI'] = os.environ.get('DATABASE_URL')
    app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
    app.config['WTF_CSRF_ENABLED'] = True

    # Inicializar extensiones
    db.init_app(app)
    login_manager.init_app(app)
    migrate.init_app(app, db)
    csrf.init_app(app)

    login_manager.login_view = 'auth.login'
    login_manager.login_message = 'Por favor inicia sesión para acceder.'
    login_manager.login_message_category = 'warning'

    # Registrar blueprints
    from app.auth import auth_bp
    app.register_blueprint(auth_bp)

    from app.admin import admin_bp
    app.register_blueprint(admin_bp, url_prefix='/admin')

    from app.main import main_bp
    app.register_blueprint(main_bp)

    from app.pacientes import pacientes_bp
    app.register_blueprint(pacientes_bp, url_prefix='/pacientes')

    from app.clientes import clientes_bp
    app.register_blueprint(clientes_bp, url_prefix='/clientes')

    from app.cups import cups_bp
    app.register_blueprint(cups_bp, url_prefix='/cups')

    from app.atenciones import atenciones_bp
    app.register_blueprint(atenciones_bp, url_prefix='/atenciones')

    from app.cartera import cartera_bp
    app.register_blueprint(cartera_bp, url_prefix='/cartera')

    from app.rips import rips_bp
    app.register_blueprint(rips_bp, url_prefix='/rips')

    from app.informes import informes_bp
    app.register_blueprint(informes_bp, url_prefix='/informes')

    from app.listas_precios import listas_bp
    app.register_blueprint(listas_bp, url_prefix='/listas')

    # Context processor global
    from datetime import datetime as _dt
    @app.context_processor
    def inject_now():
        return {'now': _dt.utcnow()}

    return app
