import 'package:flutter/material.dart';
import 'package:flutter_nti/core/utils/color.dart';

class MyContainer extends StatelessWidget {
  final Function()? onTap;
  final Widget? children;
  const MyContainer({super.key, required this.onTap, required this.children});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: AppColor.backcontainer,
          borderRadius: BorderRadius.circular(45),
        ),
        child: children,
      ),
    );
  }
}
