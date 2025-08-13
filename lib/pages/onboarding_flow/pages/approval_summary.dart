import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';

class ApprovalSummary extends StatefulWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;
  final void Function(int) jumpToPage;

  const ApprovalSummary({
    super.key,
    required this.onContinue,
    required this.onboardingController,
    required this.jumpToPage,
  });

  @override
  State<ApprovalSummary> createState() => _ApprovalSummaryState();
}

class _ApprovalSummaryState extends State<ApprovalSummary> {
  List<String> docType = ['CNIC', 'Passport'];
  List<String> foodLicenseCheck = ['Yes', 'No'];

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.fromLTRB(20, 20, 20, keyboardHeight + 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  onBoardingHeader(
                    'assets/send_logo.svg',
                    'Send for Approval',
                    'Review your information and submit for approval.',
                  ),
                  SizedBox(height: 30),
                  _createRow(
                    'Kitchen Details',
                    0,
                    'Kitchen Name: ',
                    widget.onboardingController.kitchenName,
                  ),
                  _createRow(
                    'Chef Story',
                    1,
                    'Chef Name: ',
                    widget.onboardingController.chefName,
                  ),
                  _createRow('Kitchen Availability',2),
                  _createRow(
                    'Kitchen Location',
                    3,
                    'Location: ',
                    widget.onboardingController.address,
                  ),
                  _createRow('Identity Documents',5),
                ],
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: keyboardHeight > 0 ? keyboardHeight + 40 : 20,
              child: Button(
                text: "Submit for Approval",
                textColor: Colors.white,
                color: Color(0xffd25f1e),
                onTap: () {
                  widget.onContinue();
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _createRow(
    String title,
    int pageIndex, [
    String? subItem1,
    String? value1,
    String? subItem2,
    String? value2,
  ]) {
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
                    title,
                    style: TextStyle(
                      color: Color(0xff600e10),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  GestureDetector(
                    onTap: () => widget.jumpToPage(pageIndex),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 6, 0),
                      child: SvgPicture.asset('assets/edit.svg'),
                    ),
                  ),
                ],
              ),
              if (subItem1 != null && value1 != null) ...[
                SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      subItem1,
                      style: TextStyle(
                        color: Color(0xff600e10),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      '${value1}',
                      style: TextStyle(
                        color: Color(0xffd25f1e),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
              if (subItem2 != null && value2 != null)
                Row(
                  children: [
                    Text(
                      subItem2,
                      style: TextStyle(
                        color: Color(0xff600e10),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      value2,
                      style: TextStyle(
                        color: Color(0xffd25f1e),
                        fontSize: 12,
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
