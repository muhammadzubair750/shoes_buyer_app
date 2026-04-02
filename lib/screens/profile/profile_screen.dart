import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';
import 'package:shoes_buyer_app/provider/auth_provider.dart';
import 'package:shoes_buyer_app/provider/profile_provider.dart';
import 'package:shoes_buyer_app/screens/upload_product_screen/upload_product_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    // Load user data from SecureStorage
    Future.microtask(() {
      Provider.of<ProfileProvider>(
        context,
        listen: false,
      ).loadUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profile",
          style: TextStyle(
            fontSize: 16,
            fontFamily: 'AirbnbCereal',
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
            color: AppColors.headingTextColor,
          ),
        ),
      ),
      body: profileProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// PROFILE IMAGE WITH EDIT ICON
            Stack(
              alignment: Alignment.center,
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage:
                  AssetImage("assets/images/profile.png"),
                ),

                /// EDIT ICON
                Positioned(
                  bottom: 0,
                  right: 4,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/editProfileScreen');
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFF5B9EE1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              ],
            ),

            const SizedBox(height: 16),

            /// NAME
            Text(
              profileProvider.name.isNotEmpty
                  ? profileProvider.name
                  : "No Name",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 6),

            /// EMAIL
            Text(
              profileProvider.email.isNotEmpty
                  ? profileProvider.email
                  : "No Email",
              style: const TextStyle(
                fontSize: 16,
                fontFamily: 'AirbnbCereal',
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: AppColors.headingTextColor,
              ),
            ),

            const SizedBox(height: 30),
            _profileMenuItem(
              context,
              icon: Icons.add_box_outlined,
              title: "Add Product",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AddProductUIScreen()));
              },
            ),



            /// MENU ITEMS
            _profileMenuItem(
              context,
              icon: Icons.shopping_bag_outlined,
              title: "My Orders",
              onTap: () {},
            ),
            _profileMenuItem(
              context,
              icon: Icons.favorite_border,
              title: "Wishlist",
              onTap: () {},
            ),
            _profileMenuItem(
              context,
              icon: Icons.payment_outlined,
              title: "Payment Methods",
              onTap: () {},
            ),
            _profileMenuItem(
              context,
              icon: Icons.settings_outlined,
              title: "Settings",
              onTap: () {},
            ),
            authProvider.loader
                ? const CircularProgressIndicator()
                : _profileMenuItem(
              context,
              icon: Icons.logout,
              title: "Logout",
              isLogout: true,
              onTap: () {
                authProvider.logout(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// TAPPABLE PROFILE MENU ITEM
  Widget _profileMenuItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        required VoidCallback onTap,
        bool isLogout = false,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              blurRadius: 12,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isLogout ? Colors.red : const Color(0xFF5B9EE1),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isLogout ? Colors.red : Colors.black,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}