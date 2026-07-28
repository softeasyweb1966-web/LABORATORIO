from flask import Blueprint

listas_bp = Blueprint('listas', __name__, template_folder='templates')

from app.listas_precios import routes  # noqa
