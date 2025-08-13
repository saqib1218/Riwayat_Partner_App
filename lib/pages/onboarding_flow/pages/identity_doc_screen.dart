import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';
import 'package:riwayat_app/utils/media_helper.dart';

class IdentityDocScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;

  const IdentityDocScreen({
    super.key,
    required this.onContinue,
    required this.onboardingController,
  });

  @override
  State<IdentityDocScreen> createState() => _IdentityDocScreenState();
}

class _IdentityDocScreenState extends State<IdentityDocScreen> {
  final GlobalKey<FormState> _identityDocFormKey = GlobalKey<FormState>();
  List<String> docType = ['CNIC', 'Passport'];
  List<String> foodLicenseCheck = ['Yes', 'No'];
  File? _pickedDocument;
  final _ntnNumberController = TextEditingController();

  void initState() {
    super.initState();
    widget.onboardingController.docType = '';
    widget.onboardingController.selectedDocument = null;
    _ntnNumberController.text = widget.onboardingController.ntnNumber;
  }

  void selectDocument() async {
    _pickedDocument = await MediaHelper().pickDocument();
    if (_pickedDocument != null) {
      setState(() {
        widget.onboardingController.selectedDocument = _pickedDocument;
      });
    }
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
              padding: EdgeInsets.fromLTRB(20, 20, 20, keyboardHeight + 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  onBoardingHeader(
                    'assets/doc_logo.svg',
                    'Identity Documents',
                    'Upload your identity documents for verification.',
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _identityDocFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        DropdownButtonFormField(
                          decoration: InputDecoration(
                            label: Text(
                              'Choose Document Type',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                          ),
                          items: docType.map((item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select an option';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() {
                              widget.onboardingController.docType = value!;
                              _pickedDocument = null;
                            });
                          },
                        ),
                        SizedBox(height: 14),
                        if (widget.onboardingController.docType.isNotEmpty) ...[
                          Text(
                            'Upload ${widget.onboardingController.docType}',
                            style: TextStyle(
                              color: Color(0xff600e10),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(),
                            child: DottedBorder(
                              options: RoundedRectDottedBorderOptions(
                                radius: Radius.circular(10),
                                dashPattern: [5, 3],
                                strokeWidth: 2,
                                padding: EdgeInsets.all(16),
                                color: Color(0xff797979),
                              ),
                              child: Center(
                                child: Column(
                                  children: [
                                    if (_pickedDocument == null) ...[
                                      SvgPicture.asset('assets/upload.svg'),
                                      SizedBox(height: 8),
                                      Text(
                                        'Upload clear photos of your ${widget.onboardingController.docType}',
                                        style: TextStyle(
                                          color: Color(0xff9c9c9c),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                    ],
                                    if (_pickedDocument != null) ...[
                                      Text(
                                        'Selected Document is: ${widget.onboardingController.selectedDocument?.path.split('/').last}',
                                      ),
                                    ],
                                    GestureDetector(
                                      onTap: selectDocument,
                                      child: Container(
                                        width: 90,
                                        decoration: BoxDecoration(
                                          color: Color(0xffCCF6D2),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        padding: EdgeInsets.all(6),
                                        // margin: EdgeInsets.symmetric(horizontal: 30),
                                        child: Center(
                                          child: Text(
                                            'Select',
                                            style: TextStyle(
                                              color: Color(0xff00A91B),
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                        SizedBox(height: 16),
                        TextFormField(
                          keyboardType: TextInputType.number,
                          controller: _ntnNumberController,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'Enter your NTN Number',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'NTN Number (Optional)',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          validator: (value) {
                            return null;
                          },
                          onSaved: (value) {
                            widget.onboardingController.ntnNumber = value!;
                          },
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        SizedBox(height: 20),
                        DropdownButtonFormField(
                          decoration: InputDecoration(
                            label: Text(
                              'Do you have a Food License?',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                          ),
                          items: foodLicenseCheck.map((item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select an option';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() {
                              widget.onboardingController.foodLicenseCheck =
                                  value!;
                            });
                          },
                        ),
                        SizedBox(height: 20),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          value: widget.onboardingController.decleration,
                          activeColor: Color(0xffd25f1e),
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Text(
                            "I declare that the above information is true and correct, I agree to abide by the terms & conditions.",
                            style: TextStyle(
                              color: Color(0xff600e10),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              widget.onboardingController.decleration = value!;
                            });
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
                  if (_identityDocFormKey.currentState!.validate()) {
                    print(widget.onboardingController.selectedDocument);
                    if (widget.onboardingController.selectedDocument == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please upload document.')),
                      );
                      return;
                    }
                    if (widget.onboardingController.decleration == false) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please tick the decleration.')),
                      );
                      return;
                    }
                    print(widget.onboardingController.decleration);
                    widget.onboardingController.ntnNumber =
                        _ntnNumberController.text.trim();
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
}
