class RegisterState {}

class InitialState extends RegisterState {}


class RegisterLoadingState extends RegisterState {}

class RegisterSuccessState extends RegisterState {}

class RegisterErrorState extends RegisterState {
  String? errorMessage;
  RegisterErrorState({required this.errorMessage});
}
class UpdatePasswordR extends RegisterState {
  final bool initialValue;
  UpdatePasswordR({required this.initialValue});
}