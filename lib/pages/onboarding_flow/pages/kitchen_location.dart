import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';

class KitchenLocation extends StatefulWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;

  const KitchenLocation({
    super.key,
    required this.onContinue,
    required this.onboardingController,
  });

  @override
  State<KitchenLocation> createState() => _KitchenLocationState();
}

class _KitchenLocationState extends State<KitchenLocation> {
  final GlobalKey<FormState> _kitchenLocationFormKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _deliveryInstructionController = TextEditingController();
  final _googleLinkController = TextEditingController();

  List<String> city = ['Karachi'];
  List<String> cityZone = [
    'Clifton',
    'Defence',
    'North Nazimabad',
    'Federal b area',
    'Korangi',
    'Saddar',
    'Landhi',
    'Nazimabad',
  ];

  @override
  void initState() {
    super.initState();
    widget.onboardingController.city = city[0];
    _addressController.text = widget.onboardingController.address;
    _deliveryInstructionController.text = widget.onboardingController.deliveryInstructions;
    _googleLinkController.text = widget.onboardingController.googlemapLink;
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
              padding: EdgeInsets.fromLTRB(0, 20, 0, keyboardHeight + 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  onBoardingHeader(
                    'assets/location_logo.svg',
                    'Kitchen Location',
                    'Where is your kitchen located?',
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _kitchenLocationFormKey,
                    child: Column(
                      children: [
                        TextFormField(
                          keyboardType: TextInputType.text,
                          maxLength: 50,
                          maxLines: 2,
                          controller: _addressController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'Enter your complete kitchen address',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Full Address',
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
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField(
                                value: city[0],
                                decoration: InputDecoration(
                                  label: Text(
                                    'City',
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
                                items: city.map((item) {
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
                                onChanged: null,
                              ),
                            ),
                            SizedBox(width: 4),
                            Expanded(
                              child: DropdownButtonFormField(
                                value: widget.onboardingController.cityZone.isNotEmpty ? widget.onboardingController.cityZone : null,
                                decoration: InputDecoration(
                                  label: Text(
                                    'City Zone',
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
                                items: cityZone.map((item) {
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
                                    widget.onboardingController.cityZone =
                                        value!;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 24),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          maxLength: 50,
                          maxLines: 2,
                          controller: _deliveryInstructionController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'Near Dolmen mall, floor number...',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Delivery Instructions & Nearest Landmark',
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
                        SizedBox(height: 10),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          controller: _googleLinkController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'Place a google map URL',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Google Map Link',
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
                  if (_kitchenLocationFormKey.currentState!.validate()) {
                    widget.onboardingController.address = _addressController.text.trim();
                    widget.onboardingController.deliveryInstructions = _deliveryInstructionController.text.trim();
                    widget.onboardingController.googlemapLink = _googleLinkController.text.trim();
                    widget.onboardingController.saveToLocal();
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
