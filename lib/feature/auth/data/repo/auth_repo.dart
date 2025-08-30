
import 'package:flutter_nti/feature/auth/data/model/userModel.dart';

abstract class AuthRepo {
  Future<String?> register({String? email, String? password, String? name});
  Future<String?> login({String? email, String? password});
  Future<String?> forgetPassword({String? email});
  Future<void> logOut();
  Future<UserModel?> getUser(String uid);
}
