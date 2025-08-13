import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:riwayat_app/models/availability.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingController extends ChangeNotifier {
  String kitchenName = '';
  String? kitchenTagline = '';
  File? kitchenTaglineAudio;
  bool isLogoAssistanceReq = false;
  File? kitchenLogo;
  String chefName = '';
  String chefJourney = '';
  File? journeyAudio;
  String marketingBio = '';
  File? marketingAudio;
  bool isAssistanceReq = false;
  List<DayAvailability> selectedAvailability = [];
  String address = '';
  String city = '';
  String cityZone = '';
  String deliveryInstructions = '';
  String googlemapLink = '';
  String docType = '';
  File? selectedDocument;
  String ntnNumber = '';
  String foodLicenseCheck = '';
  bool decleration = false;

  Future<void> saveToLocal() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('kitchenName', kitchenName);
    prefs.setString('kitchenTagline', kitchenTagline ?? '');
    prefs.setBool('isLogoAssistanceReq', isLogoAssistanceReq);
    prefs.setString('chefName', chefName);
    prefs.setString('chefJourney', chefJourney);
    prefs.setString('marketingBio', marketingBio);
    prefs.setBool('isAssistanceReq', isAssistanceReq);
    prefs.setString('address', address);
    prefs.setString('city', city);
    prefs.setString('cityZone', cityZone);
    prefs.setString('deliveryInstructions', deliveryInstructions);
    prefs.setString('googlemapLink', googlemapLink);
    prefs.setString('docType', docType);
    prefs.setString('foodLicenseCheck', foodLicenseCheck);
    prefs.setBool('decleration', decleration);
    final availabilityJsonList = selectedAvailability
        .map((day) => jsonEncode(day.toJson()))
        .toList();
    prefs.setStringList('selectedAvailability', availabilityJsonList);
  }

  Future<void> loadFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    kitchenName = prefs.getString('kitchenName') ?? '';
    kitchenTagline = prefs.getString('kitchenTagline') ?? '';
    isLogoAssistanceReq = prefs.getBool('isLogoAssistanceReq') ?? false;
    chefName = prefs.getString('chefName') ?? '';
    chefJourney = prefs.getString('chefJourney') ?? '';
    marketingBio = prefs.getString('marketingBio') ?? '';
    isAssistanceReq = prefs.getBool('isAssistanceReq') ?? false;
    address = prefs.getString('address') ?? '';
    city = prefs.getString('city') ?? '';
    cityZone = prefs.getString('cityZone') ?? '';
    deliveryInstructions = prefs.getString('deliveryInstructions') ?? '';
    googlemapLink = prefs.getString('googlemapLink') ?? '';
    docType = prefs.getString('docType') ?? '';
    foodLicenseCheck = prefs.getString('foodLicenseCheck') ?? '';
    decleration = prefs.getBool('decleration') ?? false;
    final availabilityJsonList =
        prefs.getStringList('selectedAvailability') ?? [];

    selectedAvailability = availabilityJsonList
        .map((jsonStr) => DayAvailability.fromJson(jsonDecode(jsonStr)))
        .toList();
    notifyListeners();
  }
}
