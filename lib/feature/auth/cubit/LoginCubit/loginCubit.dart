import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/helper/TextEditingController.dart';
import 'package:flutter_nti/feature/auth/data/repo/auth_impleme.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(InitialState());
  AuthImpleme authRepo = AuthImpleme();
  Future<void> login({required String email, required String password}) async {
    emit(LoginLoadingState());
    final result = await authRepo.login(email: email, password: password);

    if (result == null) {
      emit(LoginSuccessState());
    } else {
      emit(LoginErrorState(errorMessage: result));
    }
  }

  forgetPasswordd() async {
    final result = await authRepo.forgetPassword(
      email: MyTextEditingController.loginEmail.text,
    );

    if (result == "Success") {
      emit(ForgetPasswordSucessState());
    } else {
      emit(ForgetPassworderorrState(errorMessage: result));
    }
  }

  Future<void> getUser(String uid) async {
    try {
      emit(GetUserLoading());

      final user = await authRepo.getUser(uid);

      if (user != null) {
        MyTextEditingController.loginEmail.clear();
        MyTextEditingController.loginPassword.clear();
        emit(GetUserSuccess(user: user));
      } else {
        emit(GetUserError(errorMessage: "User not found"));
      }
    } catch (e) {
      emit(GetUserError(errorMessage: e.toString()));
    }
  }
   changePassword(bool baswordSecure) {
    baswordSecure = !baswordSecure;
    emit(UpdatePassword(initialValue: baswordSecure));
  }
}
