import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/contact_us.dart';
import 'package:riwayat_app/pages/signup_flow/pages/confirm_signup.dart';
import 'package:riwayat_app/pages/signup_flow/pages/mobile_num_screen.dart';
import 'package:riwayat_app/pages/signup_flow/pages/otp_screen.dart';
import 'package:riwayat_app/pages/signup_flow/pages/owner_details_screen.dart';
import 'package:riwayat_app/pages/signup_flow/pages/pinset_up_screen.dart';
import 'package:riwayat_app/pages/signup_flow/signup_controller.dart';

class SignupFlow extends StatefulWidget {
  const SignupFlow({super.key});

  @override
  State<SignupFlow> createState() => _SignupFlowState();
}

class _SignupFlowState extends State<SignupFlow> {
  late PageController _controller;
  final SignupController _signupController = SignupController();

  int _currentPage = 0;
  final int _totalPages = 5;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  void nextPage() {
    if (_currentPage < _totalPages - 1) {
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() => _currentPage++);
    } else {
      print("all pages done");
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() => _currentPage--);
    } else if (_currentPage == 0) {
      Navigator.pop(context);
    }
  }

  void jumpToPage(int index) {
    if(index >= 0 && index < _totalPages) {
      _controller.jumpToPage(index);
      setState(() {
        _currentPage = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: LinearProgressIndicator(
              value: (_currentPage + 1) / _totalPages,
              backgroundColor: Color(0xffd4d4d4),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xff00a91b)),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: PageView(
                controller: _controller,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  MobilenumScreen(signupController: _signupController, onContinue: nextPage),
                  OtpScreen(signupController: _signupController, onContinue: nextPage),
                  PinsetupScreen(onContinue: nextPage, signupController: _signupController),
                  OwnerdetailsScreen(onContinue: nextPage, signupController: _signupController),
                  ConfirmSignup(signupController: _signupController),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  AppBar appBar(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      leading: _currentPage !=2 ? GestureDetector(
        onTap: () => _previousPage(),
        child: Container(
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            'assets/arrow_left_orange.svg',
            height: 20,
            width: 20,
          ),
        ),
      ) : null,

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
