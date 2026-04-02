
import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 335,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 18,
              fontFamily: 'AirbnbCereal',
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
              color: AppColors.whiteColor
          ),
        ),
      ),
    );
  }
}
