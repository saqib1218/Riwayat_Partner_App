import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

Widget onBoardingHeader(String assetPath, String title, String desc) {
  return Column(
    children: [
      Container(child: SvgPicture.asset(assetPath)),
      SizedBox(height: 18),
      Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xff600e10),
          fontSize: 34,
          fontWeight: FontWeight.w600,
        ),
      ),
      SizedBox(height: 10),
      Text(
        desc,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Color(0xffd25f1e),
          fontSize: 16,
          fontWeight: FontWeight.w200,
        ),
      ),
    ],
  );
}
