import 'package:flutter/material.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/product_card.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_svg/svg.dart';

class CategoryScreen extends StatelessWidget {
  final String category;
  final List<ProductModel> products;

  const CategoryScreen({
    Key? key,
    required this.category,
    required this.products,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products
        .where((p) => p.category == category)
        .toList();

    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 45),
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
                  "${category.toUpperCase()}",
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
          Padding(
            padding: EdgeInsetsGeometry.only(left: 20, right: 20, top: 20),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${filteredProducts.length}  items",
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
              ],
            ),
          ),
          Expanded(
            child: SizedBox(
              child: Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                child: GridView.builder(
                  itemCount: filteredProducts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.6,
                  ),
                  itemBuilder: (context, index) {
                    return productCard(filteredProducts[index], context);
                    // return productCard(
                    //   filteredProducts[index].title,
                    //   "\$${filteredProducts[index].price}",
                    //   filteredProducts[index].image,
                    // );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
