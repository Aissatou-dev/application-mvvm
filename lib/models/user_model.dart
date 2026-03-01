class UserModel {
  final int _identifiant;
  String _prenomNom;
  String _nomUtilisateur;
  String _email;

  UserModel({
    required int identifiant,
    required String prenomNom,
    required String nomUtilisateur,
    required String email
  }) : _identifiant = identifiant, 
      _prenomNom = prenomNom, 
      _nomUtilisateur = nomUtilisateur, 
      _email = email {
        //validation des données
        _validationIdentifiant( _identifiant);
        _validationPrenomNom(_prenomNom);
        _validationNomUtilisateur(_nomUtilisateur);
        _validationEmail(_email);
      }
      //les regles metiers privates
      _validationIdentifiant(int identifiant){
        if(identifiant < 0){
          throw Exception("L'identifiant ne peut pas être négatif");
        }
      }
      _validationPrenomNom(String prenomNom){
        if(prenomNom.trim().isEmpty){
          throw Exception("Le prénom et le nom ne peuvent pas être vide");
        }
      }
      _validationNomUtilisateur(String nomUtilisateur){
        if(nomUtilisateur.trim().contains(' ')){
          throw Exception("Le nom d'utilisateur ne doit pas contenir de l'espace");
        }
      }
      _validationEmail(String email){
        if(email.trim().contains("0")){
          throw Exception("L'email ne contenir un @");
        }
      }   
      // les getters
      int get indentifiant =>_identifiant;
      String get prenomNom => _prenomNom;
      String get nomUtilisateur => _nomUtilisateur;
      String get email => _email;

      //les methodes metiers
      void changerPrenomNom(String nouveauPrenomNom){
        _validationPrenomNom(nouveauPrenomNom);
        _prenomNom= nouveauPrenomNom;
      }  
      void changerNomUtilisateur( String nouveauNomUtilisateur){
        _validationNomUtilisateur(nouveauNomUtilisateur);
        _nomUtilisateur = nouveauNomUtilisateur;
      }
      void changerEmail(String nouveauEmail){
        _validationEmail(nouveauEmail);
        _email = nouveauEmail;
      }
 
}