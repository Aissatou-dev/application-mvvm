//sans utilisationview model
import 'package:application_mvvm/models/user_model.dart';
import 'package:application_mvvm/repostories/user_repostorie.dart';

class UserViewModel {
  final UserRepostorie repostorie; //polymorphisme

  UserViewModel(this.repostorie);

  //declaration des variable d'etat qui gerer l'affichage
  List<UserModel> users = [];
  String? erreur;
  bool isLoading = false;
  Future <void> chargementUsers() async {
    erreur = null;
    isLoading = true;
    try{
      await repostorie.fetchAllUsers(); //un vrai repostorie qui recupere les utilisateurs   
    }
    catch(e){
      erreur = e.toString();
       isLoading = false;
    }
    finally{
      isLoading = false;
    }
  }
  
}