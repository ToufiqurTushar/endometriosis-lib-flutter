import 'package:flutter/material.dart';
import 'package:flutter_rapid/flutter_rapid.dart';

import '../method/utils.dart';


extension StringExtension on String {
  toColor() {
    var hexColor = replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    if (hexColor.length == 8) {
      return Color(int.parse("0x$hexColor"));
    }
  }
  String trDigit() => Utils.isLocaleBn()?Utils.getDigitBanglaFromEnglish(this)??"":trDigits;

  /// Translates the month names / AM-PM markers of a string formatted by [DateFormat]
  /// (e.g. "02 Dec 2026", "10:30 AM") and converts its digits for the active locale.
  String trDate() {
    final translated = replaceAllMapped(
      RegExp(r'\b(January|February|March|April|May|June|July|August|September|October|November|December|Jan|Feb|Mar|Apr|Jun|Jul|Aug|Sep|Oct|Nov|Dec|AM|PM)\b'),
      (m) => m.group(0)!.tr,
    );
    return translated.trDigit();
  }
}


