import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/models/audioInput.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riwayat_app/utils/media_helper.dart';

class KitchenDetailsScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;

  const KitchenDetailsScreen({
    super.key,
    required this.onContinue,
    required this.onboardingController,
  });

  @override
  State<KitchenDetailsScreen> createState() => _KitchenDetailsScreenState();
}

class _KitchenDetailsScreenState extends State<KitchenDetailsScreen> {
  final GlobalKey<FormState> _kitchenDetailsFormKey = GlobalKey<FormState>();
  final _kitchenNameController = TextEditingController();
  final _taglineController = TextEditingController();
  File? _image;
  final _picker = ImagePicker();
  final taglineMediaHelper = MediaHelper();
  final taglineAudio = Audioinput();

  @override
  void initState() {
    super.initState();
    _kitchenNameController.text = widget.onboardingController.kitchenName;
    _taglineController.text = widget.onboardingController.kitchenTagline ?? '';
    final existingAudio = widget.onboardingController.kitchenTaglineAudio;
    if (existingAudio != null && existingAudio.existsSync()) {
      setState(() {
        taglineAudio.audioPath = existingAudio.path;
      });
    }
  }

  @override
  void dispose() {
    _kitchenNameController.dispose();
    _taglineController.dispose();
    taglineMediaHelper.disposeResources();
    super.dispose();
  }

  pickImageFile() async {
    if (Platform.isIOS) {
      final status = await Permission.photos.request();

      if (status.isGranted || status.isLimited) {
        final pickedImage = await _picker.pickImage(
          source: ImageSource.gallery,
        );
        if (pickedImage != null) {
          setState(() {
            _image = File(pickedImage.path);
          });
        }
      } else if (status.isPermanentlyDenied) {
        await openAppSettings();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Photo library access is required.')),
        );
      }
    } else {
      // Android handling
      final status = await Permission.photos.request();
      if (status.isGranted) {
        final pickedImage = await _picker.pickImage(
          source: ImageSource.gallery,
        );
        if (pickedImage != null) {
          setState(() {
            _image = File(pickedImage.path);
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    print(
      'Checkbox current state: ${widget.onboardingController.isLogoAssistanceReq}',
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.fromLTRB(20, 20, 20, keyboardHeight + 100),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  onBoardingHeader(
                    'assets/chef_logo.svg',
                    'Kitchen Details',
                    'Let\'s introduce your kitchen to the world! Share a name, a story, and a few pictures so customers can feel connected.',
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _kitchenDetailsFormKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          keyboardType: TextInputType.text,
                          controller: _kitchenNameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'eg. Mama\'s Kitchen, Spice Corner',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Name of Your Kitchen',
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
                        // TextFormField(
                        //   keyboardType: TextInputType.text,
                        //   controller: _taglineController,
                        //   decoration: InputDecoration(
                        //     border: OutlineInputBorder(
                        //       borderSide: BorderSide(color: Color(0xff797979)),
                        //     ),
                        //     hintText: 'A short flavor story...',
                        //     hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                        //     label: Text(
                        //       'Kitchen Tagline (optional)',
                        //       style: TextStyle(
                        //         color: Color(0xff600e10),
                        //         fontSize: 16,
                        //         fontWeight: FontWeight.w400,
                        //       ),
                        //     ),
                        //     suffixIcon: GestureDetector(
                        //       behavior: HitTestBehavior.opaque,
                        //       onTap: () async {
                        //         if (taglineAudio.isRecording) {
                        //           final path = await taglineMediaHelper
                        //               .stopRecording();
                        //           if (path != null) {
                        //             setState(() {
                        //               taglineAudio.isRecording = false;
                        //               taglineAudio.audioPath = path;
                        //             });
                        //             widget
                        //                 .onboardingController
                        //                 .kitchenTaglineAudio = File(
                        //               path,
                        //             );
                        //           }
                        //         } else {
                        //           await taglineMediaHelper.startRecording(
                        //             fileName: 'tagline.m4a',
                        //           );
                        //           setState(() {
                        //             taglineAudio.isRecording = true;
                        //           });
                        //         }
                        //       },
                        //       child: taglineAudio.isRecording
                        //           ? Icon(Icons.stop)
                        //           : Icon(Icons.mic),
                        //     ),
                        //   ),
                        //   validator: (value) {
                        //     return null;
                        //   },
                        //   onTapOutside: (PointerDownEvent event) {
                        //     FocusManager.instance.primaryFocus?.unfocus();
                        //   },
                        // ),
                        // if (taglineAudio.audioPath != null) ...[
                        //   SizedBox(height: 14),
                        //   Row(
                        //     children: [
                        //       GestureDetector(
                        //         onTap: () async {
                        //           if (taglineAudio.isPlaying) {
                        //             await taglineMediaHelper.stopPlaying();
                        //             setState(() {
                        //               taglineAudio.isPlaying = false;
                        //             });
                        //           } else {
                        //             setState(() {
                        //               taglineAudio.isPlaying = true;
                        //             });
                        //             await taglineMediaHelper.playAudio(
                        //               taglineAudio.audioPath!,
                        //             );
                        //           }
                        //         },
                        //         child: Container(
                        //           width: 120,
                        //           decoration: BoxDecoration(
                        //             color: Color(0xffd25f1e),
                        //             borderRadius: BorderRadius.circular(10),
                        //           ),
                        //           padding: EdgeInsets.all(6),
                        //           // margin: EdgeInsets.symmetric(horizontal: 30),
                        //           child: Center(
                        //             child: Text(
                        //               taglineAudio.isPlaying
                        //                   ? 'Stop Audio'
                        //                   : 'Play Audio',
                        //               style: TextStyle(
                        //                 color: Colors.white,
                        //                 fontSize: 16,
                        //                 fontWeight: FontWeight.bold,
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //       SizedBox(width: 10),
                        //       Text(
                        //         taglineAudio.audioPath!
                        //             .split(Platform.pathSeparator)
                        //             .last,
                        //         style: TextStyle(
                        //           color: Color(0xff600e10),
                        //           fontSize: 14,
                        //           fontWeight: FontWeight.w400,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ],
                        TextFormField(
                          keyboardType: TextInputType.text,
                          maxLines: 1,
                          controller: _taglineController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xff797979)),
                            ),
                            hintText: 'A short flavor story',
                            hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                            label: Text(
                              'Kitchen Tagline (Optional)',
                              style: TextStyle(
                                color: Color(0xff600e10),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () async {
                                if (taglineAudio.isRecording) {
                                  final path = await taglineMediaHelper
                                      .stopRecording();
                                  if (path != null) {
                                    setState(() {
                                      taglineAudio.isRecording = false;
                                      taglineAudio.audioPath = path;
                                    });
                                    widget
                                        .onboardingController
                                        .kitchenTaglineAudio = File(
                                      path,
                                    );
                                  }
                                } else {
                                  await taglineMediaHelper.startRecording(
                                    fileName: 'journey.m4a',
                                  );
                                  setState(() {
                                    taglineAudio.isRecording = true;
                                  });
                                }
                              },
                              icon: taglineAudio.isRecording
                                  ? Icon(Icons.stop)
                                  : Icon(Icons.mic),
                            ),
                          ),
                          onTapOutside: (PointerDownEvent event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                        ),
                        if (taglineAudio.audioPath != null) ...[
                          SizedBox(height: 14),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () async {
                                  if (taglineAudio.isPlaying) {
                                    await taglineMediaHelper.stopPlaying();
                                    setState(() {
                                      taglineAudio.isPlaying = false;
                                    });
                                  } else {
                                    setState(() {
                                      taglineAudio.isPlaying = true;
                                    });
                                    await taglineMediaHelper.playAudio(
                                      taglineAudio.audioPath!,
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
                                      taglineAudio.isPlaying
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
                                taglineAudio.audioPath!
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
                        SizedBox(height: 20),
                        Text(
                          'Kitchen Logo',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            color: Color(0xff600e10),
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 6),
                        GestureDetector(
                          onTap: pickImageFile,
                          child: Container(
                            width: 90,
                            decoration: BoxDecoration(
                              color: Color(0xffd25f1e),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: EdgeInsets.all(6),
                            // margin: EdgeInsets.symmetric(horizontal: 30),
                            child: Center(
                              child: Text(
                                'Upload',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 14),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          value:
                              widget.onboardingController.isLogoAssistanceReq,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Color(0xffd25f1e),
                          title: Text(
                            "If you want us to help you build your logo, select this",
                            style: TextStyle(
                              color: Color(0xff600e10),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onChanged: (value) {
                            print('Checkbox manually changed to: $value');
                            setState(() {
                              widget.onboardingController.isLogoAssistanceReq =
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
                  if (_kitchenDetailsFormKey.currentState!.validate()) {
                    if (_image == null &&
                        !widget.onboardingController.isLogoAssistanceReq) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Please upload image')),
                      );
                      return;
                    }
                    widget.onboardingController.kitchenLogo = _image;
                    widget.onboardingController.kitchenName =
                        _kitchenNameController.text;
                    widget.onboardingController.kitchenTagline =
                        _taglineController.text;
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
