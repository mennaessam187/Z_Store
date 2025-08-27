abstract class ProductState {}

class ProductInitState extends ProductState {}

class ProductLoadingState extends ProductState {}

class ProductSuccessState extends ProductState {
  List<dynamic> products;
  ProductSuccessState({required this.products});
}

class ProductErrorState extends ProductState {
  String message;
  ProductErrorState({required this.message});
}

class Signoutloading extends ProductState {}

class SignoutSuccess extends ProductState {}

class SignoutError extends ProductState {
  String message;
  SignoutError({required this.message});
}
