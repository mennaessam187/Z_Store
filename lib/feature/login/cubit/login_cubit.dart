import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/feature/login/cubit/login_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitState());

  static LoginCubit get(context) => BlocProvider.of(context);

  login(String username, String password) async {
    final dio = Dio();

    try {
      emit(LoginLoadingState());
      Response response = await dio.post(
        "https://fakestoreapi.com/auth/login",
        data: {"username": username, "password": password},
      );
      String token = response.data['token'];
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      emit(LoginSuccessState(token: token));
    } catch (e) {
      print("Error:$e");
      emit(LoginErrorState(message: e.toString()));
    }
  }
}
