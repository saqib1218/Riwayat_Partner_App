import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';

class MenuSetupScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;

  const MenuSetupScreen({
    super.key,
    required this.onContinue,
    required this.onboardingController,
  });

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.fromLTRB(20, 50, 20, 50),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  onBoardingHeader(
                    'assets/add_logo.svg',
                    'Menu Setup',
                    'Dish Menu setup will be done once the kitchen is Approved',
                  ),
                  SizedBox(height: 40),
                  Container(
                    padding: EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Color(0xffffd2b8),
                      borderRadius: BorderRadius.circular(20),
                      border: BoxBorder.all(color: Color(0xffd25f1e))
                    ),
                    child: Text(
                      textAlign: TextAlign.center,
                      'Tip: For each dish, you\'ll need to provide pictures, a short story and details. You can start preparing these while waiting for approval',
                      style: TextStyle(
                        color: Color(0xff600e10),
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: keyboardHeight > 0 ? keyboardHeight + 40 : 20,
              child: Button(
                text: "Continue",
                textColor: Colors.white,
                color: Color(0xffd25f1e),
                onTap: () {
                  onContinue();
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
