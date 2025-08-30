import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';

Widget productCard(ProductModel product, BuildContext context) {
  return Stack(
    children: [
      Positioned.fill(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColor.backcontainer,
                blurRadius: 6,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
      ),
      Container(
        alignment: Alignment.center,
        height: 200,
        decoration: BoxDecoration(
          color: AppColor.backcontainer,
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: Image.network(
          product.image,
          fit: BoxFit.contain,
          width: double.infinity,
          height: 150,
        ),
      ),
      Positioned(
        top: 0,
        right: 0,
        child: IconButton(
          onPressed: () {
            context.read<HomeCubit>().toggleFavorite(product);
          },
          icon: Icon(
            product.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: product.isFavorite ? Colors.red : Colors.grey,
          ),
        ),
      ),
      Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.title,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(
                "\$${product.price}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
