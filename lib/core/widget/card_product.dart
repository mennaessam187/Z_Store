import 'package:flutter/material.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';

Widget productCardForCart(ProductModel product, BuildContext context) {
  return Container(
    width: 300,
    height: 150,
    decoration: BoxDecoration(
      color: AppColor.backcontainer,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(image: NetworkImage(product.image)),
            ),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 150,
                child: Text(
                  "${product.title}",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColor.blackTextColor,
                    fontSize: 13,
                  ),
                ),
              ),
              SizedBox(height: 3),
              Text(
                "\$${product.price}",
                style: TextStyle(color: AppColor.greuTextColor, fontSize: 14),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(onPressed: () {}, icon: Icon(Icons.add)),
                    ],
                  ),
                  Text("0"),
                  Row(
                    children: [
                      IconButton(onPressed: () {}, icon: Icon(Icons.remove)),
                    ],
                  ),
                  IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
