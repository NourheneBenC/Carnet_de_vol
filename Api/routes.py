from flask import Blueprint, request, jsonify, current_app

from extensions import db
from models import Utilisateur, Vol, HistoriqueVol
from schemas import UtilisateurSchema, VolSchema, HistoriqueVolSchema
from datetime import datetime

bp = Blueprint('api', __name__)

# Utilisateur CRUD
@bp.route('/utilisateurs', methods=['GET'])
def get_utilisateurs():
    utilisateurs = Utilisateur.query.all()
    return jsonify(UtilisateurSchema(many=True).dump(utilisateurs))

@bp.route('/utilisateurs/<int:id>', methods=['GET'])
def get_utilisateur(id):
    utilisateur = Utilisateur.query.get_or_404(id)
    return jsonify(UtilisateurSchema().dump(utilisateur))

@bp.route('/utilisateurs', methods=['POST'])
def add_utilisateur():
    data = request.get_json(force=True) or {}
    if not isinstance(data, dict):
        return jsonify({'error': 'Invalid input'}), 400
    for field in ["date_creation", "date_modification"]:
        if field in data and isinstance(data[field], str):
            try:
                data[field] = datetime.strptime(data[field], "%Y-%m-%d %H:%M:%S")
            except Exception:
                data[field] = None
    utilisateur = Utilisateur(**data)
    db.session.add(utilisateur)
    db.session.commit()
    return jsonify(UtilisateurSchema().dump(utilisateur)), 201

@bp.route('/utilisateurs/<int:id>', methods=['PUT'])
def update_utilisateur(id):
    utilisateur = Utilisateur.query.get_or_404(id)
    data = request.get_json(force=True) or {}
    if not isinstance(data, dict):
        return jsonify({'error': 'Invalid input'}), 400
    for key, value in data.items():
        setattr(utilisateur, key, value)
    db.session.commit()
    return jsonify(UtilisateurSchema().dump(utilisateur))

@bp.route('/utilisateurs/<int:id>', methods=['DELETE'])
def delete_utilisateur(id):
    utilisateur = Utilisateur.query.get_or_404(id)
    db.session.delete(utilisateur)
    db.session.commit()
    return '', 204

# Vol 
@bp.route('/vols', methods=['GET'])
def get_vols():
    vols = Vol.query.all()
    return jsonify(VolSchema(many=True).dump(vols))

@bp.route('/vols/<int:id>', methods=['GET'])
def get_vol(id):
    vol = Vol.query.get_or_404(id)
    return jsonify(VolSchema().dump(vol))

@bp.route('/vols', methods=['POST'])
def add_vol():
    data = request.get_json(force=True) or {}
    if not isinstance(data, dict):
        return jsonify({'error': 'Invalid input'}), 400
    from datetime import datetime, date, time
    date_fields = ["date_vol", "date_creation", "date_modification"]
    time_fields = ["heure_depart", "heure_arrivee"]
    for field in date_fields:
        if field in data and isinstance(data[field], str):
            try:
                data[field] = datetime.strptime(data[field], "%Y-%m-%d").date() if field == "date_vol" else datetime.strptime(data[field], "%Y-%m-%d %H:%M:%S")
            except Exception:
                data[field] = None
    for field in time_fields:
        if field in data and isinstance(data[field], str):
            try:
                data[field] = datetime.strptime(data[field], "%H:%M:%S").time()
            except Exception:
                data[field] = None
    vol = Vol(**data)
    db.session.add(vol)
    db.session.commit()
    return jsonify(VolSchema().dump(vol)), 201

@bp.route('/vols/<int:id>', methods=['PUT'])
def update_vol(id):
    vol = Vol.query.get_or_404(id)
    data = request.get_json(force=True) or {}
    if not isinstance(data, dict):
        return jsonify({'error': 'Invalid input'}), 400
    for key, value in data.items():
        setattr(vol, key, value)
    db.session.commit()
    return jsonify(VolSchema().dump(vol))

@bp.route('/vols/<int:id>', methods=['DELETE'])
def delete_vol(id):
    vol = Vol.query.get_or_404(id)
    db.session.delete(vol)
    db.session.commit()
    return '', 204

# HistoriqueVol
@bp.route('/historique_vols', methods=['GET'])
def get_historique_vols():
    historiques = HistoriqueVol.query.all()
    return jsonify(HistoriqueVolSchema(many=True).dump(historiques))

@bp.route('/historique_vols/<int:id>', methods=['GET'])
def get_historique_vol(id):
    historique = HistoriqueVol.query.get_or_404(id)
    return jsonify(HistoriqueVolSchema().dump(historique))

@bp.route('/historique_vols', methods=['POST'])
def add_historique_vol():
    data = request.get_json(force=True) or {}
    if not isinstance(data, dict):
        return jsonify({'error': 'Invalid input'}), 400
    historique = HistoriqueVol(**data)
    db.session.add(historique)
    db.session.commit()
    return jsonify(HistoriqueVolSchema().dump(historique)), 201

@bp.route('/historique_vols/<int:id>', methods=['PUT'])
def update_historique_vol(id):
    historique = HistoriqueVol.query.get_or_404(id)
    data = request.get_json(force=True) or {}
    if not isinstance(data, dict):
        return jsonify({'error': 'Invalid input'}), 400
    for key, value in data.items():
        setattr(historique, key, value)
    db.session.commit()
    return jsonify(HistoriqueVolSchema().dump(historique))

@bp.route('/historique_vols/<int:id>', methods=['DELETE'])
def delete_historique_vol(id):
    historique = HistoriqueVol.query.get_or_404(id)
    db.session.delete(historique)
    db.session.commit()
    return '', 204
