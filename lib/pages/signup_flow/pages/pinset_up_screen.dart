import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/signup_flow/signup_controller.dart';

class PinsetupScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final SignupController signupController;
  final GlobalKey<FormState> _pinFormKey = GlobalKey<FormState>();
  final _pin1controller = TextEditingController();
  final _pin2controller = TextEditingController();

  PinsetupScreen({
    super.key,
    required this.onContinue,
    required this.signupController,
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
              padding: EdgeInsets.fromLTRB(50, 20, 50, keyboardHeight + 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  onBoardingHeader(
                    'assets/lock_logo.svg',
                    'PIN Setup',
                    'This is also your password to login',
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _pinFormKey,
                    child: Column(
                      children: [
                        Text(
                          'Provide your PIN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xff600e10),
                            fontSize: 14,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        SizedBox(height: 20),
                        Pinput(
                          controller: _pin1controller,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            if (value == null || value.length < 4) {
                              return 'Enter a 4-digit PIN';
                            }
                            return null;
                          },

                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        SizedBox(height: 30),
                        Text(
                          'Confirm your PIN',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xff600e10),
                            fontSize: 14,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        SizedBox(height: 20),
                        Pinput(
                          controller: _pin2controller,
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            if (value == null || value.length < 4) {
                              return 'Enter a 4-digit PIN';
                            }
                            if (_pin1controller.text != value) {
                              return 'PIN does not match';
                            }
                            return null;
                          },
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                      ],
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
                  if (_pinFormKey.currentState!.validate()) {
                    signupController.pin = _pin2controller.text.trim();
                    onContinue();
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
