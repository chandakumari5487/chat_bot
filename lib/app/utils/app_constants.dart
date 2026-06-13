import 'package:flutter/material.dart';

class AppConstants {
  static final primaryColor = const Color.fromRGBO(124, 77, 255, 1);
  static final secondaryColor = Colors.white;
  static final bgdColor = const Color.fromRGBO(245, 243, 255, 1);
  static final crdColor = Colors.white;
  static final successColor = Colors.green;
  static final alertColor = Colors.red;
  static final orangeColor = Colors.orange;
  static final greyColor = Colors.grey.shade600;
  static final logoColor = const Color.fromRGBO(255, 199, 89, 1);
  static final pointTextColor = const Color.fromRGBO(236, 201, 144, 1);
  static final textPrimaryColor = const Color.fromRGBO(17, 24, 39, 1);
  static final textSecondaryColor = const Color.fromRGBO(107, 114, 128, 1);
  static final spaceHeight10 = const SizedBox(height: 10);
  static final spaceHeight20 = const SizedBox(height: 20);
  static final spaceHeight30 = const SizedBox(height: 30);
  static final spaceWidth10 = const SizedBox(width: 10);

  static final headingStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
  );

  static final subHeadingStyle = TextStyle(
    fontSize: 15,
    color: textSecondaryColor,
    height: 1.5,
  );

  static final buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: secondaryColor,
  );

  static final textStyleCommonL = TextStyle(
    fontWeight: FontWeight.bold,
    color: logoColor,
  );

  static final textStyleCommonB = TextStyle(color: bgdColor);

  static final borderRadius12 = BorderRadius.circular(12);

  static final borderRadius16 = BorderRadius.circular(16);

  static final borderRadius24 = BorderRadius.circular(24);
}
