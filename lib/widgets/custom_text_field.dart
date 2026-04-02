
import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final Widget? suffixIcon;
  final TextEditingController controller;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.isPassword = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 335,
      height: 54,
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: const TextStyle(
            fontSize: 14,
            fontFamily: 'AirbnbCereal',
            fontWeight: FontWeight.w400,
            letterSpacing: 0,
            color: AppColors.blackColor
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
              fontSize: 14,
              fontFamily: 'AirbnbCereal',
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
              color: AppColors.headingTextColor
          ),
          prefixIcon: Icon(prefixIcon, color: AppColors.headingTextColor),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: AppColors.whiteColor,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
