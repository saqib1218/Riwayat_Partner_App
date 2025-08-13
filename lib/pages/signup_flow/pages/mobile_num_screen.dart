import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/pages/signup_flow/signup_controller.dart';

class MobilenumScreen extends StatelessWidget {
  final VoidCallback onContinue;
  final GlobalKey<FormState> _mobFormKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  final SignupController signupController;

  MobilenumScreen({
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
              padding: EdgeInsets.fromLTRB(24, 20, 24, keyboardHeight + 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 30),
                  Text(
                    'Welcome!',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Color(0xff600e10),
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Join our community of passionate home chefs and start sharing your delicious homemade meals with food lovers in your area.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xffd25f1e),
                      fontSize: 16,
                      fontWeight: FontWeight.w200,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    child: Column(
                      children: [
                        _buildInfoRow(
                          'assets/favorite.svg',
                          'Cook with passion, serve with love',
                        ),
                        SizedBox(height: 5),
                        _buildInfoRow(
                          'assets/users.svg',
                          'Build your local food community',
                        ),
                        SizedBox(height: 5),
                        _buildInfoRow(
                          'assets/chef.svg',
                          'Turn your kitchen into a business',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                  Form(
                    key: _mobFormKey,
                    child: TextFormField(
                      controller: _controller,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff797979)),
                        ),
                        hintText: 'Enter mobile number eg. 03xxxxx',
                        hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                        label: Text(
                          'Kitchen Owner Mobile Number',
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
                  ),
                  SizedBox(height: 20),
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
                  if (_mobFormKey.currentState!.validate()) {
                    signupController.mobile = _controller.text.trim();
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

  Widget _buildInfoRow(String assetPath, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(assetPath),
        SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: Color(0xff600e10),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
