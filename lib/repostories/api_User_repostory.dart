import 'dart:convert';

import 'package:application_mvvm/dto/user_dto.dart';
import 'package:application_mvvm/models/user_model.dart';
import 'package:application_mvvm/repostories/user_repostorie.dart';
import 'package:http/http.dart' as http;

class  ApiUserRepostory implements UserRepostorie  {
  static const String _baseUrl= "https://jsonplaceholder.typicode.com";
  @override
  Future<UserModel> deleteUser(UserModel user) {
  
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async{
    List<UserModel> users = [];
  try{
    final reponse = await http.get(Uri.parse('$_baseUrl/users'));
    if(reponse.statusCode==200){
      print(reponse.body);
      //triatement avec UserDto, UserModel

      //recuperation du resultat en map dynamic
      final resultat= jsonDecode(reponse.body);

      //convertir le rsultat en list map
      List<Map<String, dynamic>> contenu= List<Map<String, dynamic>>.from(resultat);

      //convertir la list map en list UserModel
      users = contenu.map((utilisateurEncours){


      //convertir l'utilisateur en cours en Dto
      UserDto dto= UserDto.fromJson(utilisateurEncours);

      //convertir le dto en Model
      UserModel user= UserModel(
        identifiant: dto.id,
       prenomNom: dto.name, 
       nomUtilisateur: dto.username, 
       email: dto.email);
       //on retourn le user model dans la liste 
       return user;
      }).toList();
      return users;


    }else{
      print("erreur de chargement des utilisateurs");
      throw Exception("erreur lors du vhargement des utilisateurs");
    }

  }
  catch(e){
    rethrow; //important
  }
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
   
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
   
    throw UnimplementedError();
  }

}