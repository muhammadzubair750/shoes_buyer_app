import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';
import 'package:shoes_buyer_app/provider/auth_provider.dart';
import 'package:shoes_buyer_app/widgets/custom_text_field.dart';
import 'package:sign_in_button/sign_in_button.dart';
import '../../widgets/custom_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    final provider= Provider.of<AuthProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 160),
        child: Column(
          children: [
           const Text(
              "Create Account",
              style: TextStyle(
                  fontSize: 28,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                  color: AppColors.headingTextColor
              ),
            ),
            const Text(
              "Let’s Create Account Together",
              style: TextStyle(
                  fontSize: 16,
                  fontFamily: 'AirbnbCereal',
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0,
                  color: AppColors.subHeadingTextColor,
              ),
            ),

            const SizedBox(height: 40),
            CustomTextField(
              hintText: "Full Name",
              prefixIcon: Icons.person_outline,
              controller: provider.nameController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: "Email Address",
              prefixIcon: Icons.email_outlined,
              controller: provider.emailController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: "Password",
              prefixIcon: Icons.lock_outline,
              controller: provider.passwordController,
              isPassword: !provider.isPasswordVisible,
              suffixIcon:  IconButton(
                icon: Icon(
                  provider.isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
                onPressed: () {
                  provider.togglePasswordVisibility();
                },
              ),

            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: "Confirm Password",
              prefixIcon: Icons.lock_outline,
              controller: provider.confirmPasswordController,
              isPassword: !provider.isConfirmPasswordVisible,
              suffixIcon:  IconButton(
                icon: Icon(
                  provider.isConfirmPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
                onPressed: () {
                  provider.toggleConfirmPasswordVisibility();
                },
              ),
            ),
            const SizedBox(height: 30),
            Consumer<AuthProvider>(
              builder: (context, provider, child) {
                return provider.loader
                    ? Center(child: CircularProgressIndicator())
                    : CustomButton(
                  text: "Sign Up",
                  onPressed: () {

                    provider.signup(context);
                    // Navigator.pushNamed(context, '/login');
                  },
                );
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 54,
              width: 335,
              child: SignInButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                Buttons.google,
                text: "Signin with Google",
                onPressed: () {},
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Already have an account?",
                  style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'AirbnbCereal',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                      color: AppColors.subHeadingTextColor,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  child: const Text("Login",style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'AirbnbCereal',
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0,
                      color: AppColors.headingTextColor
                  ),),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
