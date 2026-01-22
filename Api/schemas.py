from extensions import ma
from models import Utilisateur, Vol, HistoriqueVol

class UtilisateurSchema(ma.SQLAlchemyAutoSchema):
    class Meta:
        model = Utilisateur
        load_instance = True

class VolSchema(ma.SQLAlchemyAutoSchema):
    class Meta:
        model = Vol
        load_instance = True

class HistoriqueVolSchema(ma.SQLAlchemyAutoSchema):
    class Meta:
        model = HistoriqueVol
        load_instance = True
