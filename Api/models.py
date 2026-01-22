from extensions import db

class Utilisateur(db.Model):
    __tablename__ = 'utilisateurs'
    id = db.Column(db.Integer, primary_key=True)
    nom = db.Column(db.String(100), nullable=False)
    prenom = db.Column(db.String(100), nullable=False)
    email = db.Column(db.String(150), unique=True, nullable=False)
    mot_de_passe = db.Column(db.String(255), nullable=False)
    telephone = db.Column(db.String(20))
    adresse = db.Column(db.Text)
    date_creation = db.Column(db.DateTime)
    date_modification = db.Column(db.DateTime)
    actif = db.Column(db.Boolean, default=True)
    vols = db.relationship('Vol', backref='utilisateur', lazy=True)
    historiques = db.relationship('HistoriqueVol', backref='utilisateur', lazy=True)

class Vol(db.Model):
    __tablename__ = 'vols'
    id = db.Column(db.Integer, primary_key=True)
    utilisateur_id = db.Column(db.Integer, db.ForeignKey('utilisateurs.id'), nullable=False)
    date_vol = db.Column(db.Date)
    heure_depart = db.Column(db.Time)
    heure_arrivee = db.Column(db.Time)
    aerodrome_depart = db.Column(db.String(100))
    aerodrome_arrivee = db.Column(db.String(100))
    immatriculation_avion = db.Column(db.String(20))
    type_avion = db.Column(db.String(50))
    type_vol = db.Column(db.Enum('jour', 'nuit', name='type_vol_enum'))
    nature_vol = db.Column(db.String(100))
    latitude_depart = db.Column(db.Numeric(10,8))
    longitude_depart = db.Column(db.Numeric(11,8))
    nom_instructeur = db.Column(db.String(100))
    observations = db.Column(db.Text)
    archive = db.Column(db.Boolean, default=False)
    date_creation = db.Column(db.DateTime)
    date_modification = db.Column(db.DateTime)

class HistoriqueVol(db.Model):
    __tablename__ = 'historique_vols'
    id = db.Column(db.Integer, primary_key=True)
    vol_id = db.Column(db.Integer)
    utilisateur_id = db.Column(db.Integer, db.ForeignKey('utilisateurs.id'), nullable=False)
    date_archivage = db.Column(db.DateTime)
    date_vol = db.Column(db.Date)
    heure_depart = db.Column(db.Time)
    heure_arrivee = db.Column(db.Time)
    duree_vol = db.Column(db.Time)
    aerodrome_depart = db.Column(db.String(100))
    aerodrome_arrivee = db.Column(db.String(100))
    immatriculation_avion = db.Column(db.String(20))
    type_vol = db.Column(db.Enum('jour', 'nuit', name='type_vol_enum_hist'))
    observations = db.Column(db.Text)
