import 'package:flutter_nti/feature/home/data/model/product_model.dart';

class HomeState {}

class InitState extends HomeState {}

class SignOutLoading extends HomeState {}

class SignOutSuccess extends HomeState {}

class SignOutError extends HomeState {
  final String messageError;
  SignOutError({required this.messageError});
}
class ProductuploadedSuccess extends HomeState{

}
class ProductGetSuccess extends HomeState{
  List<ProductModel> products;
  ProductGetSuccess({required this.products});
}
class ProductGetError extends HomeState{
    final String messageError;
  ProductGetError({required this.messageError});
}
class ProductGetloadig extends HomeState{
  
}

class ProductUploadError extends HomeState {
  final String messageError;
  ProductUploadError({required this.messageError});
}
class ProductUploadLoading extends HomeState {}
