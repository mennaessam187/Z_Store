import 'package:flutter/material.dart';
import 'package:flutter_nti/core/utils/color.dart';
import 'package:flutter_nti/core/utils/icons.dart';
import 'package:flutter_nti/core/widget/circle_container.dart';
import 'package:flutter_nti/core/widget/mybutton.dart';
import 'package:flutter_nti/feature/home/view/main_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                      Navigator.of(context).pop();
                    },
                    children: Icon(Icons.arrow_back_rounded),
                  ),
                ],
              ),
            ),
            SizedBox(height: 100),
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: SvgPicture.asset(Appicons.mask, fit: BoxFit.cover),
                  ),
                  SvgPicture.asset(Appicons.con),
                ],
              ),
            ),
            Text(
              "Order Confirmed!",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),

            Text(
              "Your order has been confirmed, we will send ",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColor.greuTextColor,
              ),
            ),

            Text(
              "you confirmation email shortly. ",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppColor.greuTextColor,
              ),
            ),
            SizedBox(height: 120),
            MyButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => MainScreen()),
                );
              },
              text: "Continue Shopping",
            ),
          ],
        ),
      ),
    );
  }
}
