import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_nti/feature/home/data/repo/homerepo.dart';

class RepoImplementation extends Homerepo {
  @override
  void usersignouthome() async {
    await FirebaseAuth.instance.signOut();
  }
  @override
  Future<void> uploadProductsForUser(String uid) async {
  try {
  
    String data = await rootBundle.loadString("assets/data/Product.json");
    List<dynamic> jsonResult = jsonDecode(data);

    List<ProductModel> products = jsonResult.map((item) {
      return ProductModel.fromMap(item);
    }).toList();

    final userProductsCollection = FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .collection("products");

    for (var product in products) {
      await userProductsCollection
          .doc(product.id.toString())
          .set(product.toMap());
    }

    print("success $uid");
  } catch (e) {
    print("error $e");
  }
}

  @override
 Future<List<ProductModel>> fetchUserProducts(String uid) async {
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .collection("products")
        .get();

    return snapshot.docs.map((doc) {
      return ProductModel.fromMap(doc.data());
    }).toList();
  } catch (e) {
    print("Error: $e");
    return [];
  }
}
@override
Future<void> updateProductForUser(String uid, ProductModel product) async {
  final docRef = FirebaseFirestore.instance
      .collection("users")
      .doc(uid)
      .collection("products")
      .doc(product.id.toString());

  await docRef.update(product.toMap());
}

}
