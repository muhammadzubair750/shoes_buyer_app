import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_buyer_app/core/constant/app_colors.dart';
import 'package:shoes_buyer_app/provider/auth_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> onboardingData = [
    {
      "image": "assets/images/onboard1.png",
      "title": "Start Journey With Nike",
      "subtitle": "Smart, Gorgeous & Fashionable Collection"
    },
    {
      "image": "assets/images/onboard2.png",
      "title": "Follow Latest Style Shoes",
      "subtitle": "There Are Many Beautiful And Attractive Plants To Your Room"
    },
    {
      "image": "assets/images/onboard3.png",
      "title": "Summer Shoes Nike 2022",
      "subtitle": "Amet Minim Lit Nodeseru Saku Nandu sit Alique Dolor"
    },
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkUser();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   checkUser();
    // });
  }
  void checkUser() async {

    final provider = Provider.of<AuthProvider>(context, listen: false);

    bool isLoggedIn =
    await provider.checkLogin();

    if(isLoggedIn){

      Navigator.pushReplacementNamed(
          context,
          '/home');

    }else{

      Navigator.pushReplacementNamed(
          context,
          '/login');

    }

  }

  @override
  Widget build(BuildContext context) {

    bool isLastPage = currentIndex == onboardingData.length - 1;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [

            /// PageView
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        /// Image
                        Image.asset(
                          onboardingData[index]["image"]!,
                          height: 181,
                          width: 324,
                        ),

                        const SizedBox(height: 40),

                        /// Title
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                               onboardingData[index]["title"]!,
                              style: TextStyle(
                                fontSize: 40,
                                fontFamily: 'AirbnbCereal',
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0,
                                color: AppColors.headingTextColor
                              ),
                            ),

                             SizedBox(height: 16),

                            /// Subtitle
                            Text(
                              onboardingData[index]["subtitle"]!,
                              style: const TextStyle(
                                fontSize: 20,
                                color: AppColors.subHeadingTextColor,
                                fontFamily: 'AirbnbCereal',
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0,
                              ),
                            ),

                          ],
                        ),


                      ],
                    ),
                  );
                },
              ),
            ),

            /// Indicator
            Row(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    onboardingData.length,
                        (index) => buildDot(index),
                  ),

                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: SizedBox(
                    width: 165,
                    height: 54,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.buttonColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      onPressed: () {

                        if (isLastPage) {
                          Navigator.pushReplacementNamed(context, "/signup");
                        } else {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }

                      },
                      child: Text(
                        isLastPage ? "Get Started" : "Next",
                        style: const TextStyle(
                          fontSize: 18,
                          fontFamily: 'AirbnbCereal',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      // margin: const EdgeInsets.only(right: 1),
      height: 8,
      width: currentIndex == index ? 50 : 15,
      decoration: BoxDecoration(
        color: currentIndex == index
            ? AppColors.buttonColor
            : AppColors.whiteColor,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
