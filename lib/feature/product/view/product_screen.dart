import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/feature/login/view/login_screen.dart';
import 'package:flutter_nti/feature/product/cubit/product_cubit.dart';
import 'package:flutter_nti/feature/product/cubit/product_state.dart';

class ProductScreenManage extends StatelessWidget {
  const ProductScreenManage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit()..fetchProduct(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.red,
          title: Text("Product Screen", style: TextStyle(color: Colors.white)),
          actions: [
            BlocConsumer<ProductCubit, ProductState>(
              listener: (context, state) {
                if (state is SignoutSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Success"),
                      backgroundColor: Colors.green,
                    ),
                  );
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (context) => LoginScreenManage(),
                    ),
                  );
                }
                if (state is SignoutError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Error"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              builder: (context, state) {
                return IconButton(
                  onPressed: () async {
                    context.read<ProductCubit>().signout();
                  },
                  icon: Icon(Icons.exit_to_app, color: Colors.white),
                );
              },
            ),
          ],
        ),
        body: BlocConsumer<ProductCubit, ProductState>(
          listener: (context, state) {
            if (state is ProductErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error"), backgroundColor: Colors.red),
              );
            }
          },
          builder: (context, state) {
            return state is ProductSuccessState
                ? Padding(
                    padding: const EdgeInsets.all(20),
                    child: ListView.builder(
                      itemBuilder: (context, index) {
                        final products = state.products[index];

                        return Card(
                          child: ListTile(
                            leading: Image.network(
                              products["image"],
                              fit: BoxFit.fill,
                              width: 80,
                              height: 80,
                            ),
                            title: Text(
                              "${products["title"]}",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${products["category"]}",
                                  style: TextStyle(color: Colors.red),
                                ),
                                Text(
                                  "${products["price"]} EGP",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      itemCount: state.products.length,
                    ),
                  )
                : Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
