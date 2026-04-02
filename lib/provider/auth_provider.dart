
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shoes_buyer_app/model/login_model.dart';
import 'package:shoes_buyer_app/model/signup_model.dart';
import 'package:shoes_buyer_app/services/apis/api_service.dart';
import 'package:shoes_buyer_app/services/apis/local/secure_storage_service.dart';

class AuthProvider with ChangeNotifier{
  SignupModel? signupModel;
  LoginModel? loginModel;
  bool loader = false;
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  @override
  void dispose(){
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }


  Future<void> signup(BuildContext context) async {

    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    /// STEP 1 — Empty check
    if(name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty){

      Fluttertoast.showToast(
        msg: "All fields are required",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

      return;
    }

    /// STEP 2 — Proper email check
    if(!isValidEmail(email)){

      Fluttertoast.showToast(
        msg: "Enter valid email (example@gmail.com)",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

      return;
    }

    /// STEP 3 — Password length check
    if(password.length < 6){

      Fluttertoast.showToast(
        msg: "Password must be at least 6 characters",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

      return;
    }

    /// STEP 4 — Confirm password check
    if(password != confirmPassword){

      Fluttertoast.showToast(
        msg: "Password and Confirm Password do not match",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

      return;
    }

    /// STEP 5 — Call API
    loader = true;
    notifyListeners();

    try{

      final data =
      await MyAppiesServices.instance.getSignup(
        name,
        email,
        password,
      );

      signupModel = data;
      await SecureStorageService.instance.saveEmail(email);
      await SecureStorageService.instance.savePassword(password);
      await SecureStorageService.instance.saveName(name);
      Fluttertoast.showToast(
        msg: "Signup Successful",
        backgroundColor: Colors.green,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          textColor: Colors.white,
          fontSize: 16.0
      );

      Navigator.pushReplacementNamed(context, '/login');

    }
    catch(e){

      Fluttertoast.showToast(
        msg: "Signup failed",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 1,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0
      );

    }

    loader = false;
    notifyListeners();

  }
  Future<void> login(BuildContext context) async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    /// Empty check
    if(email.isEmpty || password.isEmpty){
      Fluttertoast.showToast(
        msg: "All fields are required",
        backgroundColor: Colors.red,
      );
      return;
    }

    /// Email validation
    if(!isValidEmail(email)){
      Fluttertoast.showToast(
        msg: "Enter valid email",
        backgroundColor: Colors.red,
      );
      return;
    }

    /// Password validation
    if(password.length < 6){
      Fluttertoast.showToast(
        msg: "Password must be at least 6 characters",
        backgroundColor: Colors.red,
      );
      return;
    }

    loader = true;
    notifyListeners();

    try{
      /// Step 1: Get saved email and password from secure storage
      String? savedEmail = await SecureStorageService.instance.getEmail();
      String? savedPassword = await SecureStorageService.instance.getPassword(); // ✅ new

      /// Step 2: Check if email matches
      if(savedEmail == null || savedEmail != email){
        Fluttertoast.showToast(
          msg: "Email does not match signup email",
          backgroundColor: Colors.red,
        );
        loader = false;
        notifyListeners();
        return;
      }

      /// Step 3: Check if password matches
      if(savedPassword == null || savedPassword != password){
        Fluttertoast.showToast(
          msg: "Incorrect password. Please enter the correct password",
          backgroundColor: Colors.red,
        );
        loader = false;
        notifyListeners();
        return;
      }

      /// Step 4: Call API login
      final logindata = await MyAppiesServices.instance.getLogin(email, password);
      loginModel = logindata;

      if(logindata.token != null){
        await SecureStorageService.instance.saveToken(logindata.token!);
        await SecureStorageService.instance.saveUserId(logindata.user!.id!);
        await SecureStorageService.instance.saveName(logindata.user!.name!);
        await SecureStorageService.instance.saveEmail(logindata.user!.email!);

        Fluttertoast.showToast(
          msg: "Login Successful",
          backgroundColor: Colors.green,
        );

        Navigator.pushNamed(context, '/mainScreen');
      }

    }catch(e){
      Fluttertoast.showToast(
        msg: "Login failed: ${e.toString()}",
        backgroundColor: Colors.red,
      );
    }

    loader = false;
    notifyListeners();
  }

  Future<void> logout(BuildContext context) async {

    await SecureStorageService.instance.clear();

    Navigator.pushReplacementNamed(
        context,
        '/login');

  }
  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    notifyListeners();
  }
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    notifyListeners();
  }
  bool isValidEmail(String email) {

    // Proper email regex
    final RegExp emailRegex = RegExp(
      r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
    );

    return emailRegex.hasMatch(email);

  }
  Future<bool> checkLogin() async {

    String? token =
    await SecureStorageService.instance.getToken();

    if(token != null){

      return true;

    }else{

      return false;

    }

  }
}