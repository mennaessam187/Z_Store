import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/mybutton.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_nti/feature/home/cubit/home_state.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:flutter_svg/svg.dart';

List size = ["S", "M", "L", "XL", "2XL"];

class DetailsScreen extends StatefulWidget {
  final ProductModel product;
  const DetailsScreen({super.key, required this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  double rating = 0.0;

  @override
  void initState() {
    super.initState();
    rating = (widget.product.rating.rate ?? 0).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.network(
                      widget.product.image,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    top: 45,
                    left: 20,
                    right: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyContainer(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          children: Icon(Icons.arrow_back_rounded),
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
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${widget.product.category}",
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColor.greuTextColor,
                        ),
                      ),
                      Container(
                        width: 200,
                        child: Text(
                          "${widget.product.title}",
                          style: TextStyle(
                            fontSize: 13,
                            overflow: TextOverflow.ellipsis,
                            color: AppColor.blackTextColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Price",
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColor.greuTextColor,
                        ),
                      ),
                      Text(
                        "${widget.product.price}",
                        style: TextStyle(
                          fontSize: 13,
                          overflow: TextOverflow.ellipsis,
                          color: AppColor.blackTextColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              height: 100,
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(width: 14);
                },
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return Container(
                    width: 80,
                    height: 77,
                    decoration: BoxDecoration(
                      color: AppColor.backcontainer,
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: NetworkImage(widget.product.image),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Size",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColor.blackTextColor,
                ),
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(width: 14);
                },
                scrollDirection: Axis.horizontal,
                itemCount: size.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 70,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColor.backcontainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        "${size[index]}",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: AppColor.blackTextColor,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                "Description",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColor.blackTextColor,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Container(
                height: 70,
                child: SingleChildScrollView(
                  child: Text(
                    widget.product.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColor.greuTextColor,
                    ),
                  ),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "Reviews",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColor.blackTextColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("$rating rating"),
                      StarRating(
                        rating: (widget.product.rating.rate ?? 0).toDouble(),

                        onRatingChanged: (value) {
                          setState(() {
                            if (!mounted) return;
                            rating = value;
                          });
                        },
                        color: Colors.amber,
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is ProductGetSuccess) {
                  final updatedProduct = state.products.firstWhere(
                    (p) => p.id == widget.product.id,
                    orElse: () => widget.product,
                  );

                  return MyButton(
                    onPressed: () {
                      context.read<HomeCubit>().toggleCart(updatedProduct);
                    },
                    text: updatedProduct.isCart
                        ? "Remove from Cart"
                        : "Add to Cart",
                  );
                }

                return MyButton(
                  onPressed: () {},
                  text: widget.product.isCart
                      ? "Remove from Cart"
                      : "Add to Cart",
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}