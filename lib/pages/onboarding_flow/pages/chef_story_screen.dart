import 'dart:io';

import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/models/audioInput.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';
import 'package:riwayat_app/utils/media_helper.dart';

class ChefStoryScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;

  const ChefStoryScreen({
    super.key,
    required this.onContinue,
    required this.onboardingController,
  });

  @override
  State<ChefStoryScreen> createState() => _ChefStoryScreenState();
}

class _ChefStoryScreenState extends State<ChefStoryScreen> {
  final GlobalKey<FormState> _chefStoryFormKey = GlobalKey<FormState>();
  final _chefNameController = TextEditingController();
  final _jounreyController = TextEditingController();
  final _marketingBioController = TextEditingController();
  bool enableField = true;
  final journeyMediaHelper = MediaHelper();
  final marketingMediaHelper = MediaHelper();
  final journeyAudio = Audioinput();
  final marketingBioAudio = Audioinput();

  @override
  void initState() {
    super.initState();
    _chefNameController.text = widget.onboardingController.chefName;
    _jounreyController.text = widget.onboardingController.chefJourney;
    _marketingBioController.text =
        widget.onboardingController.marketingBio ?? '';
    final existingJourneyAudio = widget.onboardingController.journeyAudio;
    final exisitingMarketingAudio = widget.onboardingController.marketingAudio;
    if (existingJourneyAudio != null && existingJourneyAudio.existsSync()) {
      setState(() {
        journeyAudio.audioPath = existingJourneyAudio.path;
      });
    }
    if (exisitingMarketingAudio != null &&
        exisitingMarketingAudio.existsSync()) {
      setState(() {
        marketingBioAudio.audioPath = exisitingMarketingAudio.path;
      });
    }
  }

  // @override
  // void initState() {
  //   super.initState();
  //   if (widget.onboardingController.onBehalf == false) {
  //     _chefNameController = TextEditingController(
  //       text: widget.onboardingController.ownerName,
  //     );
  //     enableField = false;
  //   } else {
  //     _chefNameController = TextEditingController(text: '');
  //   }
  // }

  @override
  void dispose() {
    _chefNameController.dispose();
    _jounreyController.dispose();
    _marketingBioController.dispose();
    journeyMediaHelper.disposeResources();
    marketingMediaHelper.disposeResources();
    super.dispose();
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
                children: [
                  onBoardingHeader(
                    'assets/person_logo.svg',
                    'Your Chef Story',
                    'Let customers connect with the heart behind the food.',
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _chefStoryFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          controller: _chefNameController,
                          enabled: enableField,
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'eg. Aunty Saeeda, Chef Uzma',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Your Name',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (!widget.onboardingController.isAssistanceReq &&
                                (value == null || value.isEmpty)) {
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
                          keyboardType: TextInputType.text,
                          maxLines: 4,
                          controller: _jounreyController,
                          decoration: InputDecoration(
                            // floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText:
                                'How did you start cooking? who inspired? What makes your kitchen special?',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Your Journey',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () async {
                                if (journeyAudio.isRecording) {
                                  final path = await journeyMediaHelper
                                      .stopRecording();
                                  if (path != null) {
                                    setState(() {
                                      journeyAudio.isRecording = false;
                                      journeyAudio.audioPath = path;
                                    });
                                    widget.onboardingController.journeyAudio =
                                        File(path);
                                  }
                                } else {
                                  await journeyMediaHelper.startRecording(
                                    fileName: 'journey.m4a',
                                  );
                                  setState(() {
                                    journeyAudio.isRecording = true;
                                  });
                                }
                              },
                              icon: journeyAudio.isRecording
                                  ? Icon(Icons.stop)
                                  : Icon(Icons.mic),
                            ),
                          ),
                          validator: (value) {
                            if (!widget.onboardingController.isAssistanceReq &&
                                (value == null || value.isEmpty)) {
                              return 'Enter a value';
                            }
                            return null;
                          },
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        if (journeyAudio.audioPath != null) ...[
                          SizedBox(height: 14),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  if (journeyAudio.isPlaying) {
                                    await journeyMediaHelper.stopPlaying();
                                    setState(() {
                                      journeyAudio.isPlaying = false;
                                    });
                                  } else {
                                    setState(() {
                                      journeyAudio.isPlaying = true;
                                    });
                                    await journeyMediaHelper.playAudio(
                                      journeyAudio.audioPath!,
                                    );
                                  }
                                },
                                child: Container(
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: Color(0xffd25f1e),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: EdgeInsets.all(6),

                                  // margin: EdgeInsets.symmetric(horizontal: 30),
                                  child: Center(
                                    child: Text(
                                      journeyAudio.isPlaying
                                          ? 'Stop Audio'
                                          : 'Play Audio',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                journeyAudio.audioPath!
                                    .split(Platform.pathSeparator)
                                    .last,
                                style: TextStyle(
                                  color: Color(0xff600e10),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                        SizedBox(height: 24),
                        TextFormField(
                          keyboardType: TextInputType.text,
                          maxLines: 3,
                          controller: _marketingBioController,
                          decoration: InputDecoration(
                            // floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText:
                                'e.g. "Karachi\'s finest home-style biryani',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Short Bio for Marketing',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () async {
                                if (marketingBioAudio.isRecording) {
                                  final path = await marketingMediaHelper
                                      .stopRecording();
                                  if (path != null) {
                                    setState(() {
                                      marketingBioAudio.isRecording = false;
                                      marketingBioAudio.audioPath = path;
                                    });
                                    widget.onboardingController.marketingAudio =
                                        File(path);
                                  }
                                } else {
                                  await marketingMediaHelper.startRecording(
                                    fileName: 'marketingbio.m4a',
                                  );
                                  setState(() {
                                    marketingBioAudio.isRecording = true;
                                  });
                                }
                              },
                              icon: marketingBioAudio.isRecording
                                  ? Icon(Icons.stop)
                                  : Icon(Icons.mic),
                            ),
                          ),
                          validator: (value) {
                            if (!widget.onboardingController.isAssistanceReq &&
                                (value == null || value.isEmpty)) {
                              return 'Enter a value';
                            }
                            return null;
                          },
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        if (marketingBioAudio.audioPath != null) ...[
                          SizedBox(height: 14),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  if (marketingBioAudio.isPlaying) {
                                    await marketingMediaHelper.stopPlaying();
                                    setState(() {
                                      marketingBioAudio.isPlaying = false;
                                    });
                                  } else {
                                    setState(() {
                                      marketingBioAudio.isPlaying = true;
                                    });
                                    await marketingMediaHelper.playAudio(
                                      widget
                                          .onboardingController
                                          .marketingAudio!
                                          .path,
                                    );
                                  }
                                },
                                child: Container(
                                  width: 120,
                                  decoration: BoxDecoration(
                                    color: Color(0xffd25f1e),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: EdgeInsets.all(6),
                                  // margin: EdgeInsets.symmetric(horizontal: 30),
                                  child: Center(
                                    child: Text(
                                      marketingBioAudio.isPlaying
                                          ? 'Stop Audio'
                                          : 'Play Audio',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                marketingBioAudio.audioPath!
                                    .split(Platform.pathSeparator)
                                    .last,
                                style: TextStyle(
                                  color: Color(0xff600e10),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ],
                        SizedBox(height: 14),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          value: widget.onboardingController.isAssistanceReq,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Color(0xffd25f1e),
                          title: Text(
                            "If you want us to help you build your Chef profile, select this",
                            style: TextStyle(
                              color: Color(0xff600e10),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onChanged: (value) {
                            setState(() {
                              widget.onboardingController.isAssistanceReq =
                                  value!;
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
                  if (_chefStoryFormKey.currentState!.validate()) {
                    widget.onboardingController.chefName = _chefNameController
                        .text
                        .trim();
                    widget.onboardingController.chefJourney = _jounreyController
                        .text
                        .trim();
                    widget.onboardingController.marketingBio =
                        _marketingBioController.text.trim();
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
