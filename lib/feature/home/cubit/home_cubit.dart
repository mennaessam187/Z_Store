import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/feature/home/cubit/home_state.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_nti/feature/home/data/repo/home_implement.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(InitState());
RepoImplementation r1 = RepoImplementation();
  signOut() {
    emit(SignOutLoading());
    try {
      
      r1.usersignouthome();
      emit(SignOutSuccess());
    } catch (e) {
      emit(SignOutError(messageError: e.toString()));
    }
  }
  uploadProductToCollection() async {
    emit(ProductUploadLoading());
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      await r1.uploadProductsForUser(uid);
      emit(ProductuploadedSuccess());
    } catch (e) {
      emit(ProductUploadError(messageError: e.toString()));
    }
  }

  fetchProduct() async {
    emit(ProductGetloadig());
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final products = await r1.fetchUserProducts(uid);
      emit(ProductGetSuccess(products: products));
    } catch (e) {
      emit(ProductGetError(messageError: e.toString()));
    }
  }
  toggleFavorite(ProductModel product) async {
  try {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final updatedProduct = ProductModel(
      id: product.id,
      title: product.title,
      price: product.price,
      description: product.description,
      category: product.category,
      image: product.image,
      rating: product.rating,
      isFavorite: !product.isFavorite,
      isCart: product.isCart,
    );

    await r1.updateProductForUser(uid, updatedProduct);

    final products = await r1.fetchUserProducts(uid);
    emit(ProductGetSuccess(products: products));
  } catch (e) {
    emit(ProductGetError(messageError: e.toString()));
  }
}
toggleCart(ProductModel product) async {
    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;

      final updatedProduct = ProductModel(
        id: product.id,
        title: product.title,
        price: product.price,
        description: product.description,
        category: product.category,
        image: product.image,
        rating: product.rating,
        isFavorite: product.isFavorite,
        isCart: !product.isCart,
      );

      await r1.updateProductForUser(uid, updatedProduct);

      final products = await r1.fetchUserProducts(uid);
      emit(ProductGetSuccess(products: products));
    } catch (e) {
      emit(ProductGetError(messageError: e.toString()));
    }
  }
   double calculateSubtotal(List<ProductModel> products) {
    return products.fold(0.0, (sum, item) => sum + item.price);
  }

  double get shippingCost => 10.0;

  double calculateTotal(List<ProductModel> products) {
    return calculateSubtotal(products) + shippingCost;
  }
}