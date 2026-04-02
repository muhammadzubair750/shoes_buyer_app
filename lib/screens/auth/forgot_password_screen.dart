
import 'package:flutter/material.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';
import 'package:shoes_buyer_app/widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Recovery Password",
              style: TextStyle(
                  fontSize: 24,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: AppColors.headingTextColor
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "Please Enter Your Email Address To Recieve a Verification Code",
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: AppColors.headingTextColor
              ),
            ),
            const SizedBox(height: 40),
            CustomTextField(
              hintText: "Email Address",
              prefixIcon: Icons.email_outlined,
              controller: emailController,
            ),
            const SizedBox(height: 30),
            CustomButton(
              text: "Send Reset Link",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
