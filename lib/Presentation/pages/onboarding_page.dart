// ...existing code...
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentis/utils/Colors.dart';
import 'package:rentis/utils/Images.dart';
import 'package:rentis/Presentation/widgets/elevated_button.dart';
import 'package:rentis/utils/routes/route_names.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // full-screen background image
          Positioned.fill(
            child: Image.asset(AppImages.onboarding, fit: BoxFit.cover),
          ),
          // page content on top of the image
          SafeArea(
            child: SizedBox(
              height:
                  MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.vertical,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    Flexible(
                      fit: FlexFit.loose,
                      child: Text(
                        "Welcome to Rentis,\nThe World of Premiumness",
                        style: TextStyle(
                          color: AppColors.primaryTextColor,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Flexible(
                      fit: FlexFit.loose,
                      child: Text(
                        "Discover a wide range of Premium products all at your fingertips.",
                        style: TextStyle(
                          color: AppColors.primaryTextColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Spacer(flex: 4),
                    SizedBox(
                      width: 320,
                      height: 54,
                      child: elevatedButton(
                        radius: 20,
                        fontsize: 18,
                        height: 30,
                        width: MediaQuery.of(context).size.width * 0.8,
                        fontWeight: FontWeight.bold,
                        backgroundColor: AppColors.primaryButtonColor,
                        textColor: AppColors.secondaryTextColor,
                        childText: 'Get Started',
                        onPressed: () {
                          context.goNamed(RouteNames.carList);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
