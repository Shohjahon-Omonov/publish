import 'package:finance_tracker/assets_control/app_colors.dart';
import 'package:finance_tracker/assets_control/app_fonts.dart';
import 'package:finance_tracker/assets_control/app_image.dart';
import 'package:finance_tracker/presentation/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController controller = PageController(initialPage: 0);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void clickButton() {
    if (controller.page == 0) {
      controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.mainGreen,
      body: Stack(
        children: [
          PageView(
            controller: controller,
            children: [
              page('Welcome to\nExpense Manager', AppImage.onBoarding1, 'Next'),
              page(
                '¿Are you ready to\ntake control of\nyour finaces?',
                AppImage.onBoarding2,
                'Get started',
              ),
            ],
          ),
          Container(
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.symmetric(vertical: 60, horizontal: 2),
            child: SmoothPageIndicator(
              controller: controller,
              count: 2,
              effect: WormEffect(
                activeDotColor: Appcolors.mainGreen,
                dotColor: Appcolors.lightGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget page(String text, String img, String button) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: AppFonts.semiBold.copyWith(
                  fontSize: 30,
                  color: Appcolors.darkModeGreenBar,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: EdgeInsets.fromLTRB(0, 0, 0, 24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(60)),
                color: Appcolors.backgroundGreenWhite,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(img, height: 250, fit: BoxFit.contain),
                  TextButton(
                    onPressed: clickButton,
                    child: Text(
                      button,
                      style: AppFonts.semiBold.copyWith(
                        color: Appcolors.darkModeGreenBar,
                        fontSize: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
