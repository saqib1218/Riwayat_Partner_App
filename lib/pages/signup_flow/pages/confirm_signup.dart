import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/pages/signup_flow/signup_controller.dart';

class ConfirmSignup extends StatefulWidget {
  final SignupController signupController;

  const ConfirmSignup({super.key, required this.signupController});

  @override
  State<ConfirmSignup> createState() => _ConfirmSignupState();
}

class _ConfirmSignupState extends State<ConfirmSignup> {
  bool _isLoading = false;

  void _handleSignup() async {
    setState(() {
      _isLoading = true;
    });

    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: Color(0xffd25f1e)),
      ),
    );

    await Future.delayed(Duration(seconds: 3));

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sign Up Successful!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pushNamed(context, '/dashboard');
    }

    setState(() {
      _isLoading = false;
    });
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
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 100),
                    Text(
                      'Confirm Sign Up',
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Color(0xff600e10),
                        fontSize: 34,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Review your information for sign up',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xffd25f1e),
                        fontSize: 16,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    SizedBox(height: 50),
                    Column(
                      children: [
                        _createRow(
                          'Mobile Number',
                          widget.signupController.mobile,
                        ),
                        _createRow(
                          'Owner Name',
                          widget.signupController.ownerName,
                        ),
                        if (widget.signupController.ownerEamil!.isNotEmpty)
                          _createRow(
                            'Owner Email',
                            widget.signupController.ownerEamil!,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: keyboardHeight > 0 ? keyboardHeight + 40 : 20,
              child: Button(
                text: "Sign Up",
                textColor: Colors.white,
                color: Color(0xffd25f1e),
                onTap: _isLoading ? null : _handleSignup,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _createRow(String title, String value1) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Color(0xfffde6d9),
            borderRadius: BorderRadius.circular(8),
            border: BoxBorder.all(color: Color(0xff600E10)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(6, 0, 0, 0),
                    child: SvgPicture.asset('assets/tick.svg'),
                  ),
                  SizedBox(width: 8),
                  Text(
                    '${title}: ',
                    style: TextStyle(
                      color: Color(0xff600e10),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    value1,
                    style: TextStyle(
                      color: Color(0xff600e10),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
