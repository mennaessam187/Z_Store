import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/helper/TextEditingController.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/drawer.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/loginCubit.dart';
import 'package:flutter_nti/feature/auth/cubit/LoginCubit/login_state.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_nti/feature/home/cubit/home_state.dart';
import 'package:flutter_nti/feature/home/data/model/product_model.dart';
import 'package:flutter_nti/feature/home/view/cart_screen.dart';
import 'package:flutter_nti/feature/home/view/categoryScreen.dart';
import 'package:flutter_nti/feature/home/view/details_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

  static Widget _brandChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label),
    );
  }

  static Widget _productCard(ProductModel product, BuildContext context) {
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
}

class _HomeScreenState extends State<HomeScreen> {
  String _searchQuery = "";

  //   @override
  //   void initState() {
  //     super.initState();
  //     final uid = FirebaseAuth.instance.currentUser?.uid;
  //     if (uid != null) {
  //       context.read<LoginCubit>().getUser(uid);
  //       context.read<HomeCubit>().fetchProduct();
  //     }
  //     MyTextEditingController.searchController.addListener(() {
  //       setState(() {
  //         if (!mounted) return;
  //         _searchQuery = MyTextEditingController.searchController.text
  //             .toLowerCase();
  //       });
  //     });
  //     @override
  //     void dispose() {
  //       MyTextEditingController.searchController.dispose();
  //       super.dispose();
  //     }
  //   }
  //   late final TextEditingController _searchController;
  // late final VoidCallback _listener;
  late final TextEditingController _searchController;
  late final VoidCallback _listener;
  @override
  void initState() {
    super.initState();
    _searchController = MyTextEditingController.searchController;
    _listener = () {
      if (!mounted) return;
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    };
    _searchController.addListener(_listener);

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      context.read<LoginCubit>().getUser(uid);
      context.read<HomeCubit>().fetchProduct();
    }
  }

  @override
  void dispose() {
    _searchController.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: Drawer(
          backgroundColor: Colors.white,
          child: BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return state is GetUserSuccess
                  ? CustomDrawer(use: state.user)
                  : SizedBox();
            },
          ),
        ),
        backgroundColor: Colors.white,

        body: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Builder(
                    builder: (context) => MyContainer(
                      onTap: () {},
                      children: IconButton(
                        onPressed: () {
                          Scaffold.of(context).openDrawer();
                        },
                        icon: SvgPicture.asset(
                          Appicons.menue,
                          width: 25,
                          height: 25,
                        ),
                      ),
                    ),
                  ),
                  MyContainer(
                    onTap: () {},
                    children: IconButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => CartScreen()),
                        );
                      },
                      icon: SvgPicture.asset(
                        Appicons.bag,
                        width: 25,
                        height: 25,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              const Text(
                "Hello",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              Text(
                "Welcome to Laza.",
                style: TextStyle(color: AppColor.greuTextColor),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),

                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: MyTextEditingController.searchController,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColor.searchColor,
                          hintText: "Search...",
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: AppColor.searchColor),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: AppColor.searchColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: AppColor.searchColor),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: AppColor.baseColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: const Icon(Icons.mic, color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Choose Category",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(color: AppColor.greuTextColor),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  if (state is ProductGetSuccess) {
                    final categories = state.products
                        .map((product) => product.category)
                        .toSet()
                        .toList();

                    return SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CategoryScreen(
                                    category: categories[index],
                                    products: state.products,
                                  ),
                                ),
                              );
                            },
                            child: HomeScreen._brandChip(categories[index]),
                          );
                        },
                      ),
                    );
                  } else if (state is ProductGetloadig) {
                    return const Center(child: CircularProgressIndicator());
                  } else {
                    return const SizedBox();
                  }
                },
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "New Arrival",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(color: AppColor.greuTextColor),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is ProductGetSuccess) {
                      final filteredProducts = state.products.where((product) {
                        return product.title.toLowerCase().contains(
                          _searchQuery,
                        );
                      }).toList();

                      return GridView.builder(
                        itemCount: filteredProducts.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.6,
                        ),
                        itemBuilder: (context, index) {
                          final product = filteredProducts[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => DetailsScreen(
                                    product: filteredProducts[index],
                                  ),
                                ),
                              );
                            },
                            child: HomeScreen._productCard(product, context),
                          );
                        },
                      );
                    } else if (state is ProductGetloadig) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is ProductGetError) {
                      return Center(
                        child: Text("Error: ${state.messageError}"),
                      );
                    } else {
                      return Center(child: Text("No products yet"));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
