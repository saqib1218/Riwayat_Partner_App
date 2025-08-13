import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';

class FormSubmitted extends StatelessWidget {
  const FormSubmitted({super.key});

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
                    'assets/time_logo.svg',
                    'Request Submitted!',
                    '',
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Application Recieved',
                    style: TextStyle(
                      color: Color(0xff007413),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    textAlign: TextAlign.center,
                    'Your application is now pending approval',
                    style: TextStyle(
                      color: Color(0xff007413),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 40),
                  _textbox(
                    'Need Help?',
                    'If you have any questions, feel free to contact our support team. We\'re here to help you get started!',
                  ),
                  SizedBox(height: 20),
                  _textbox(
                    'What happens next?',
                    'Our team will review your application within 24-48 hours. You\'ll receive a notification once approved.!',
                  ),
                ],
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: keyboardHeight > 0 ? keyboardHeight + 40 : 20,
              child: Button(
                text: "Go to Dashboard",
                textColor: Colors.white,
                color: Color(0xffd25f1e),
                onTap: () {
                  Navigator.pushNamed(context, '/dashboard');
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _textbox(String title, String desc) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xffffd2b8),
        borderRadius: BorderRadius.circular(20),
        border: BoxBorder.all(color: Color(0xffd25f1e)),
      ),
      child: Column(
        children: [
          Text(
            textAlign: TextAlign.center,
            title,
            style: TextStyle(
              color: Color(0xff600e10),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 6),
          Text(
            textAlign: TextAlign.center,
            desc,
            style: TextStyle(
              color: Color(0xff600e10),
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
