import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/feature/product/cubit/product_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitState());

  static ProductCubit get(context) => BlocProvider.of(context);

  fetchProduct() async {
    final dio = Dio();
    try {
      emit(ProductLoadingState());
      final responce = await dio.get("https://fakestoreapi.com/products");

      emit(ProductSuccessState(products: responce.data));
    } catch (e) {
      print("error:= $e");
      emit(ProductErrorState(message: e.toString()));
    }
  }

  signout() async {
    emit(Signoutloading());
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      pref.clear();
      emit(SignoutSuccess());
    } catch (e) {
      print("$e");
      emit(SignoutError(message: e.toString()));
    }
  }
}
