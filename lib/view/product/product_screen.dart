import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_nti/view/auth/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  List<dynamic> product = [];
  bool isLoading = false;
  final dio = Dio();

  Future<void> getProduct() async {
    try {
      setState(() {
        isLoading = true;
      });
      final responce = await dio.get("https://fakestoreapi.com/products");
      setState(() {
        product = responce.data;
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Success"), backgroundColor: Colors.green),
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("error:= $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    getProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text("Product Screen", style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () async {
              SharedPreferences pref = await SharedPreferences.getInstance();
              pref.clear();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            icon: Icon(Icons.exit_to_app, color: Colors.white),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.builder(
          itemBuilder: (context, index) {
            final products = product[index];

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
          itemCount: product.length,
        ),
      ),
    );
  }
}
