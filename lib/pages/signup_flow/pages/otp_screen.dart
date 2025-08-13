import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/signup_flow/signup_controller.dart';

class OtpScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final SignupController signupController;

  OtpScreen({
    super.key,
    required this.onContinue,
    required this.signupController,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final GlobalKey<FormState> _otpFormKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  int _secondsRemaining = 10;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _secondsRemaining = 10;
      _canResend = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        timer.cancel();
        setState(() {
          _canResend = true;
        });
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onResendCode() {
    _startTimer(); 
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.fromLTRB(24, 20, 24, keyboardHeight + 100),
              child: Column(
                children: [
                  onBoardingHeader(
                    'assets/shield_logo.svg',
                    'Verify Your Number',
                    'Enter the 4-digit code sent to your phone ${widget.signupController.mobile}',
                  ),
                  SizedBox(height: 30),
                  _pinInputform(),
                  SizedBox(height: 20),
                  _canResend
                      ? TextButton(
                          onPressed: _onResendCode,
                          child: Text(
                            'Resend Code',
                            style: TextStyle(
                              color: Color(0xffd25f1e),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : Text(
                          'Resend Code in $_secondsRemaining sec',
                          style: TextStyle(
                            color: Color(0xff600e10),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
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
                  if (_otpFormKey.currentState!.validate()) {
                    widget.signupController.otp = _controller.text.trim();
                    widget.onContinue();
                  }
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _pinInputform() {
    return Form(
      key: _otpFormKey,
      child: Column(
        children: [
          Pinput(
            controller: _controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              return value == '1234' ? null : "Incorrect Pin";
            },
            onTapOutside: (PointerDownEvent event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
          ),
        ],
      ),
    );
  }
}
