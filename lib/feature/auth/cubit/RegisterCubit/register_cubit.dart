import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/helper/TextEditingController.dart';
import 'package:flutter_nti/feature/auth/data/repo/auth_impleme.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(InitialState());
  static RegisterCubit get(context) => BlocProvider.of(context);
  bool isPasswordObscure = true;
  changePassword() {
    isPasswordObscure = !isPasswordObscure;
    emit(UpdatePasswordR(initialValue: isPasswordObscure));
  }

  AuthImpleme authRepo = AuthImpleme();
  Future<void> register({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(RegisterLoadingState());

    final result = await authRepo.register(
      email: email,
      password: password,
      name: name,
    );

    if (result == null) {
      MyTextEditingController.registerEmail.clear();
      MyTextEditingController.registerPassword.clear();
      MyTextEditingController.username.clear();
      emit(RegisterSuccessState());
    } else {
      emit(RegisterErrorState(errorMessage: result));
    }
  }
}
