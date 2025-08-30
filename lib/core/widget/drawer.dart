import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/utils/image.dart';
import 'package:flutter_nti/core/widget/awes_dialog.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/feature/auth/data/model/userModel.dart';
import 'package:flutter_nti/feature/home/cubit/home_cubit.dart';
import 'package:flutter_nti/feature/home/cubit/home_state.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomDrawer extends StatelessWidget {
  final UserModel use;
  const CustomDrawer({super.key, required this.use});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: MyContainer(
              onTap: () {},
              children: IconButton(
                onPressed: () {},
                icon: SvgPicture.asset(Appicons.m, width: 25, height: 25),
              ),
            ),
          ),

          SizedBox(height: 15),
          ListTile(
            leading: CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(Appimage.menna),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${use.name}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColor.blackTextColor,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "Verified Profile",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: AppColor.greuTextColor,
                      ),
                    ),
                    SvgPicture.asset(Appicons.badge),
                  ],
                ),
              ],
            ),

            onTap: () {},
          ),
          SizedBox(height: 10),
          ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text("Dark Mode"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text("Account Information"),
            onTap: () {},
          ),
          ListTile(
            leading: SvgPicture.asset(Appicons.lock),
            title: Text("Password"),
            onTap: () {},
          ),
          ListTile(
            leading: SvgPicture.asset(Appicons.bag),
            title: Text("Order"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.shopping_cart),
            title: Text("My Cards"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.favorite_border_outlined),
            title: Text("Wishlist"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {},
          ),
          SizedBox(height: 40),
          BlocConsumer<HomeCubit, HomeState>(
            listener: (context, state) {
              if (state is SignOutSuccess) {
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil("login", (route) => false);
              } else if (state is SignOutError) {
                Message(context, "Error", "Field To SignOut Try Again!");
              }
            },
            builder: (context, state) {
              return ListTile(
                leading: state is SignOutLoading
                    ? CircularProgressIndicator()
                    : Icon(Icons.logout, color: AppColor.redColor),
                title: Text(
                  "Logout",
                  style: TextStyle(color: AppColor.redColor),
                ),
                onTap: () {
                  context.read<HomeCubit>().signOut();
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
/*
  trailing: Container(
              width: 66,
              height: 32,
              decoration: BoxDecoration(
                color: AppColor.backcontainer,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                children: [
                  Text(
                    "order",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.greuTextColor,
                    ),
                  ),
                  Text(
                    "3",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: AppColor.greuTextColor,
                    ),
                  ),
                ],
              ),
            ),
*/