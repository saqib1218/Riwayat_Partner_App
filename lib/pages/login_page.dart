import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/contact_us.dart';
import 'package:riwayat_app/components/onboarding_header.dart';

class LoginPage extends StatelessWidget {
  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: appBar(context),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 80,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    onBoardingHeader(
                      'assets/person_logo.svg',
                      'Login',
                      'Enter your mobile number and PIN to continue',
                    ),
                    SizedBox(height: 30),
                    Form(
                      key: _loginFormKey,
                      child: Column(
                        children: [
                          TextFormField(
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xff797979),
                                ),
                              ),
                              hintText: 'Enter mobile number',
                              hintStyle: const TextStyle(
                                color: Color(0xff9c9c9c),
                              ),
                              label: const Text(
                                'Mobile Number',
                                style: TextStyle(
                                  color: Color(0xff600e10),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Mobile number is required';
                              }
                              if (!RegExp(
                                r'^(?:\+92|0092|92|0)?3[0-9]{9}$',
                              ).hasMatch(value.trim())) {
                                return 'Enter a valid mobile number';
                              }
                              return null;
                            },
                            onTapOutside: (PointerDownEvent event) {
                              FocusManager.instance.primaryFocus?.unfocus();
                            },
                          ),
                          const SizedBox(height: 20),
                          TextFormField(
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            maxLength: 4,
                            decoration: InputDecoration(
                              border: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xff797979),
                                ),
                              ),
                              hintText: 'Enter PIN',
                              hintStyle: const TextStyle(
                                color: Color(0xff9c9c9c),
                              ),
                              label: const Text(
                                'PIN',
                                style: TextStyle(
                                  color: Color(0xff600e10),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'PIN is required';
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
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
              child: Button(
                text: "Log In",
                textColor: Colors.white,
                color: const Color(0xffd25f1e),
                onTap: () {
                  if (_loginFormKey.currentState!.validate()) {
                    Navigator.pushNamed(context, '/dashboard');
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  AppBar appBar(BuildContext context) {
    return AppBar(
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            'assets/arrow_left_orange.svg',
            height: 20,
            width: 20,
          ),
        ),
      ),

      actions: [
        GestureDetector(
          onTap: () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) => ContactUs(),
          ),
          child: Container(
            margin: EdgeInsets.all(10),
            alignment: Alignment.center,
            width: 36,
            decoration: BoxDecoration(
              color: Color(0xffF7F8F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.phone, color: Color(0xffd25f1e)),
          ),
        ),
      ],
    );
  }
}
