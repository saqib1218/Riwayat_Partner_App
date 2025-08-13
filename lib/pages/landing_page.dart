import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/contact_us.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  void login(BuildContext context) {
    Navigator.pushNamed(context, '/login');
  }

  void signUp(BuildContext context) {
        Navigator.pushNamed(context, '/signup');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(right: 30),
                child: SvgPicture.asset(
                  'assets/logo_3.svg',
                  height: 150,
                  width: 150,
                ),
              ),
              const SizedBox(height: 30),
              Divider(
                height: 50,
                thickness: 2,
                indent: 30,
                endIndent: 30,
                color: Color(0xff600e10),
              ),
              Text(
                'Where food is deliverd with passion',
                style: TextStyle(
                  color: Color(0xffd25f1e),
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 100),
              Button(
                text: "Login",
                textColor: Colors.white,
                color: Color(0xffd25f1e),
                onTap: () => login(context),
              ),
              const SizedBox(height: 20),
              Button(
                text: "Sign Up as Homechef",
                textColor: Color(0xff600e10),
                color: Colors.transparent,
                onTap: () => signUp(context),
                border: Border.all(color: Color(0xff600e10), width: 3),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (context) => ContactUs(),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.phone, color: Color(0xffd25f1e)),
                    SizedBox(width: 10),
                    Text(
                      'Contact Us',
                      style: TextStyle(
                        color: Color(0xffd25f1e),
                        fontSize: 17,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
