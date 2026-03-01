import 'package:application_mvvm/models/user_model.dart';

abstract class UserRepostorie {
 Future <List<UserModel>> fetchAllUsers();
 Future<UserModel> fetchUser(int identifiant);
 Future <UserModel> updateUser(UserModel user);
 Future<UserModel> deleteUser(UserModel user);
}