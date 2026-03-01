import 'package:application_mvvm/models/user_model.dart';
import 'package:application_mvvm/repostories/user_repostorie.dart';

class FirestorUserRepostory implements UserRepostorie{
  @override
  Future<UserModel> deleteUser(UserModel user) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
    //recuperation des donnees de puis firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchUser(int identifiant) {
    // TODO: implement fetchUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}