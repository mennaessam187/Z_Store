abstract class LoginState {}

class LoginInitState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {
  String token;
  LoginSuccessState({required this.token});
}

class LoginErrorState extends LoginState {
  String message;
  LoginErrorState({required this.message});
}
