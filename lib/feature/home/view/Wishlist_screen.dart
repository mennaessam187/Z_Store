import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/product_card.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_svg/svg.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MyContainer(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    children: Icon(Icons.arrow_back_rounded),
                  ),
                  Text(
                    "Wishlist",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  MyContainer(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    children: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(Appicons.bag),
                    ),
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
                    .where("isFavorite", isEqualTo: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(
                      child: Text("No favorite products yet"),
                    );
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
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.6,
                                ),
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final data =
                                  products[index].data()
                                      as Map<String, dynamic>;
                              ProductModel product = ProductModel.fromMap(data);

                              return productCard(product, context);
                            },
                          ),
                        ),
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
