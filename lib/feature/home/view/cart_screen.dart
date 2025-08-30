import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/widget/card_product.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/mybutton.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart' show HomeCubit;
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_nti/feature/home/view/checkout_screen.dart';
import 'package:flutter_nti/feature/home/view/main_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Row(
                children: [
                  MyContainer(
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      );
                    },
                    children: Icon(Icons.arrow_back_rounded),
                  ),
                  SizedBox(width: 100),
                  Text(
                    "Cart",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection("users")
                    .doc(uid)
                    .collection("products")
                    .where("isCart", isEqualTo: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No Order products yet"));
                  }

                  final products = snapshot.data!.docs;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${products.length} items",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppColor.blackTextColor,
                              ),
                            ),
                            Text(
                              "Available in stock",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: AppColor.greuTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: ListView.separated(
                            separatorBuilder: (context, index) {
                              return SizedBox(height: 20);
                            },
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final data =
                                  products[index].data()
                                      as Map<String, dynamic>;
                              ProductModel product = ProductModel.fromMap(data);

                              return productCardForCart(product, context);
                            },
                          ),
                        ),
                      ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(thickness: 1, color: Colors.grey[300]),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 20.0,
                              right: 20,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Subtotal",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColor.greuTextColor,
                                  ),
                                ),
                                Text(
                                  "\$${context.read<HomeCubit>().calculateSubtotal(products.map((e) => ProductModel.fromMap(e.data() as Map<String, dynamic>)).toList()).toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 20.0,
                              right: 20,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Shipping cost",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColor.greuTextColor,
                                  ),
                                ),
                                Text(
                                  "\$${context.read<HomeCubit>().shippingCost.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 20.0,
                              right: 20,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Total",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.greuTextColor,
                                  ),
                                ),
                                Text(
                                  "\$${context.read<HomeCubit>().calculateTotal(products.map((e) => ProductModel.fromMap(e.data() as Map<String, dynamic>)).toList()).toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 20),
                          MyButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => CheckoutScreen(),
                                ),
                              );
                            },
                            text: "Checkout",
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
