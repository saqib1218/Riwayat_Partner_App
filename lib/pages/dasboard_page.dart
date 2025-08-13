import 'package:flutter/material.dart';
import 'package:riwayat_app/components/contact_us.dart';

class DasboardPage extends StatefulWidget {
  const DasboardPage({super.key});

  @override
  State<DasboardPage> createState() => _DasboardPageState();
}

class _DasboardPageState extends State<DasboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/onboarding'),
                child: Text("complete onboarding"),
              ),
            ),
          );
        },
      ),
    );
  }

  AppBar appBar(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Text('DashBoard'),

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
