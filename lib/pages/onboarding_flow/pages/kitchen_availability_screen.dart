import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';
import 'package:riwayat_app/components/onboarding_header.dart';
import 'package:riwayat_app/models/availability.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';

class KitchenAvailabilityScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final OnboardingController onboardingController;

  KitchenAvailabilityScreen({
    super.key,
    required this.onContinue,
    required this.onboardingController,
  });

  @override
  State<KitchenAvailabilityScreen> createState() =>
      _KitchenAvailabilityScreenState();
}

class _KitchenAvailabilityScreenState extends State<KitchenAvailabilityScreen> {
  late List<DayAvailability> weekAvailability;

  @override
  void initState() {
    super.initState();
    weekAvailability =
        widget.onboardingController.selectedAvailability.isNotEmpty
        ? widget.onboardingController.selectedAvailability
        : [
            DayAvailability(day: 'Monday'),
            DayAvailability(day: 'Tuesday'),
            DayAvailability(day: 'Wednesday'),
            DayAvailability(day: 'Thursday'),
            DayAvailability(day: 'Friday'),
            DayAvailability(day: 'Saturday'),
            DayAvailability(day: 'Sunday'),
          ];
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
                    'assets/time_logo.svg',
                    'Kitchen Availability',
                    'Mark your kitchen\'s weekly availability.',
                  ),
                  SizedBox(height: 20),
                  Container(
                    color: Color(0xffd25f1e),
                    padding: EdgeInsets.all(4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Days',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        Text(
                          'Breakfast',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        Text(
                          'Lunch',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                        Text(
                          'Dinner',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w200,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      for (var day in weekAvailability) _buildDayRow(day),
                    ],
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
                  widget.onboardingController.selectedAvailability =
                      weekAvailability;
                  widget.onboardingController.saveToLocal();
                  widget.onContinue();
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDayRow(DayAvailability day) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(child: Center(child: Text(day.day))),
          Expanded(
            child: Center(
              child: _buildCheckbox(day.breakfast, (val) {
                setState(() {
                  day.breakfast = val!;
                });
              }),
            ),
          ),
          Expanded(
            child: Center(
              child: _buildCheckbox(day.lunch, (val) {
                setState(() {
                  day.lunch = val!;
                });
              }),
            ),
          ),
          Expanded(
            child: Center(
              child: _buildCheckbox(day.dinner, (val) {
                setState(() {
                  day.dinner = val!;
                });
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckbox(bool value, ValueChanged<bool?> onChanged) {
    return Checkbox(
      value: value,
      activeColor: Color(0xffd25f1e),
      onChanged: onChanged,
    );
  }
}
