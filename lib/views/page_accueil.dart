import 'package:application_mvvm/repostories/api_User_repostory.dart';
import 'package:application_mvvm/var_globale.dart';
import 'package:application_mvvm/views_model/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm;
  void initState() {
    super.initState();
    _uvm = UserViewModel(ApiUserRepostory()); 

    _recupereUsers();
  }
  Future <void> _recupereUsers() async {
    setState(() { });
    await _uvm.chargementUsers();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accueil"),
        actions: [
          IconButton(onPressed: () {
            print("passe en mode claire");
            AppState().themeChoisi = ThemeMode.light; //modification de la variable
            AppState().update(() {});//rebuilde les pages qui sont abonnees
          }, 
          icon: Icon(Icons.light_mode),
          ),
          IconButton(onPressed: () {
            print("passe en mode sombre");
            AppState().themeChoisi = ThemeMode.dark; //modification de la variable
            AppState().update(() {});//rebuilde les pages qui sont abonnees
          }, 
          icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(
        child:_buildBody(context)
      ),
    );
  }
  Widget _buildBody(BuildContext context) {
    //chargement en cours , on affiche un indicateur de chargement
    if(_uvm.isLoading == true) {
      return  CircularProgressIndicator();
    }
    //verification de l'erreur
    if(_uvm.erreur != null) {
      return Text("une erreur est survenue: ${_uvm.erreur!}",
      style: TextStyle(color: Theme.of( context).colorScheme.error),
      );
    }
    //si liste vide
    if(_uvm.users.isEmpty) {
      return Text("Aucun utilisateur trouve");
     
    }
    //Pas besoin de if car a ce niveau oblicatoirement, la variable utilisateur contient des urilisateurs
    //donc , on retourne la liste des utilisateurs
    return ListView.separated(
     itemBuilder: (context, index) {
      //recuperation de l'utilisateur en cours
       final users = _uvm.users[index];
       return ListTile(
         title: Text(users.prenomNom),
         subtitle: Text(users.email),
       ); 
     },
     separatorBuilder: (context, index) => const Divider(),
     itemCount: _uvm.users.length
    );
   
   
    
}
}