import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:riwayat_app/components/contact_us.dart';
import 'package:riwayat_app/pages/onboarding_flow/onboarding_controller.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/approval_summary.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/chef_story_screen.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/form_submitted.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/identity_doc_screen.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/kitchen_availability_screen.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/kitchen_details_screen.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/kitchen_location.dart';
import 'package:riwayat_app/pages/onboarding_flow/pages/menu_setup_screen.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  late PageController _controller;
  final OnboardingController _onboardingController = OnboardingController();
  late Future<void> loadFromCache;

  int _currentPage = 0;
  final int _totalPages = 8;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: 0);
    loadFromCache = _onboardingController.loadFromLocal();
  }

  void nextPage() {
    if (_currentPage < _totalPages - 1) {
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() => _currentPage++);
    } else {
      print("all pages done");
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
      setState(() => _currentPage--);
    } else if (_currentPage == 0) {
      Navigator.pop(context);
    }
  }

  void jumpToPage(int index) {
    if (index >= 0 && index < _totalPages) {
      _controller.jumpToPage(index);
      setState(() {
        _currentPage = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: LinearProgressIndicator(
              value: (_currentPage + 1) / _totalPages,
              backgroundColor: Color(0xffd4d4d4),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xff00a91b)),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: PageView(
                controller: _controller,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  KitchenDetailsScreen(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                  ),
                  ChefStoryScreen(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                  ),
                  KitchenAvailabilityScreen(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                  ),
                  KitchenLocation(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                  ),
                  MenuSetupScreen(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                  ),
                  IdentityDocScreen(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                  ),
                  ApprovalSummary(
                    onContinue: nextPage,
                    onboardingController: _onboardingController,
                    jumpToPage: jumpToPage,
                  ),
                  FormSubmitted(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  AppBar appBar(BuildContext context) {
    return AppBar(
      leading: GestureDetector(
        onTap: () => _previousPage(),
        child: Container(
          margin: EdgeInsets.all(10),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            'assets/arrow_left_orange.svg',
            height: 20,
            width: 20,
          ),
        ),
      ),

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
