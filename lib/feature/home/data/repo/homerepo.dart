

import 'package:flutter_nti/feature/home/data/model/product_model.dart';

abstract class Homerepo {
  void usersignouthome();
  Future<void> uploadProductsForUser(String uid);
  Future<List<ProductModel>> fetchUserProducts(String uid);
  Future<void> updateProductForUser(String uid, ProductModel product);
}