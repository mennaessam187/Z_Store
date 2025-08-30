import 'package:flutter_nti/feature/auth/data/model/userModel.dart';

class LoginState {}

class InitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {}

class LoginErrorState extends LoginState {
  String? errorMessage;
  LoginErrorState({required this.errorMessage});
}
class UpdatePassword extends LoginState {
  bool initialValue = false;
  UpdatePassword({required this.initialValue});
}
class ForgetPasswordSucessState extends LoginState {}

class ForgetPasswordloadingState extends LoginState {}

class ForgetPassworderorrState extends LoginState {
  String? errorMessage;
  ForgetPassworderorrState({required this.errorMessage});
}
class GetUserLoading extends  LoginState{}
class GetUserSuccess extends LoginState {
  final UserModel user;
  GetUserSuccess({required this.user});
}
class GetUserError extends  LoginState{
    String? errorMessage;
  GetUserError({required this.errorMessage});
}