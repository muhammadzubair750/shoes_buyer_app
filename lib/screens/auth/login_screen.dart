import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';
import 'package:shoes_buyer_app/provider/auth_provider.dart';
import 'package:shoes_buyer_app/widgets/custom_text_field.dart';
import 'package:sign_in_button/sign_in_button.dart';
import '../../widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});


  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 160),
          child: Column(

            children: [
        
              const Text(
                "Hello Again!",
                style: TextStyle(
                    fontSize: 28,
                    fontFamily: 'AirbnbCereal',
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0,
                    color: AppColors.headingTextColor
                ),
              ),
              const Text(
                "Welcome Back You’ve Been Missed!",
                style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'AirbnbCereal',
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0,
                    color: AppColors.subHeadingTextColor
                ),
              ),
        
              const SizedBox(height: 40),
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
                suffixIcon: IconButton(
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
        
              const SizedBox(height: 15),
        
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "/forgotPasswordScreen");
                  },
                  child: const Text(
                    "Recovery Password",
                    style:TextStyle(
                        fontSize: 13,
                        fontFamily: 'AirbnbCereal',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0,
                        color: AppColors.headingTextColor
                    ),
                  ),
                ),
              ),
        
              const SizedBox(height: 20),

              Consumer<AuthProvider>(
                builder: (context, provider, child) {
                  return provider.loader
                      ? Center(child: CircularProgressIndicator())
                      : CustomButton(
                    text: "Login",
                    onPressed: () {
                      provider.login(context);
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
                    "Don’t have an account?",
                    style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'AirbnbCereal',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0,
                        color: AppColors.subHeadingTextColor
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/signup");
                    },
                    child: const Text("Sign Up",style: TextStyle(
                        fontSize: 12,
                        fontFamily: 'AirbnbCereal',
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                        color: AppColors.headingTextColor
                    ),),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
