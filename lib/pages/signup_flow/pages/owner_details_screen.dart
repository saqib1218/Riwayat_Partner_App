import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/signup_flow/signup_controller.dart';

class OwnerdetailsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final SignupController signupController;
  const OwnerdetailsScreen({
    super.key,
    required this.onContinue,
    required this.signupController,
  });

  @override
  State<OwnerdetailsScreen> createState() => _OwnerdetailsScreenState();
}

class _OwnerdetailsScreenState extends State<OwnerdetailsScreen> {
  final GlobalKey<FormState> _ownerDetailsFormKey = GlobalKey<FormState>();
  final _ownerNameController = TextEditingController();
  final _ownerEmailController = TextEditingController();
  List<String> relation = [
    'Husband',
    'Wife',
    'Son',
    'Daughter',
    'Relative',
    'Friend',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _ownerNameController.text = widget.signupController.ownerName;
    _ownerEmailController.text = widget.signupController.ownerEamil ?? '';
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  onBoardingHeader(
                    'assets/person_logo.svg',
                    'Owner Details',
                    'Provide the kitchen owner\'s information for verification',
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _ownerDetailsFormKey,
                    child: Column(
                      children: [
                        TextFormField(
                          keyboardType: TextInputType.name,
                          controller: _ownerNameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'Enter owner\'s full name',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Owner Name',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Enter a value';
                            }
                            return null;
                          },
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        SizedBox(height: 24),
                        TextFormField(
                          controller: _ownerEmailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'Enter email ID',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Owner Email (optional)',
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
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        SizedBox(height: 5),
                        Text(
                          'This email will be used for sending notifications and alerts, so we really recommend to give correct email',
                          style: TextStyle(
                            color: Color(0xff6b7280),
                            fontSize: 12,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        SizedBox(height: 14),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          value: widget.signupController.onBehalf,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Color(0xffd25f1e),
                          title: Text(
                            "Are you registering kitchen on behalf of someone else?",
                            style: TextStyle(
                              color: Color(0xff600e10),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              widget.signupController.onBehalf = value!;
                            });
                          },
                        ),
                        if (widget.signupController.onBehalf) ...[
                          SizedBox(height: 24),
                          DropdownButtonFormField(
                            value: widget.signupController.relation.isNotEmpty ? widget.signupController.relation : null,
                            decoration: InputDecoration(
                              label: Text(
                                'Relation with primary chef',
                                style: TextStyle(
                                  color: Color(0xff600e10),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xff797979),
                                ),
                              ),
                            ),
                            items: relation.map((item) {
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
                                widget.signupController.relation = value!;
                              });
                            },
                          ),
                        ],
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
                  if (_ownerDetailsFormKey.currentState!.validate()) {
                    widget.signupController.ownerName = _ownerNameController
                        .text
                        .trim();
                    widget.signupController.ownerEamil = _ownerEmailController
                        .text
                        .trim();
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
