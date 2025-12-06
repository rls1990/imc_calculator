import 'package:flutter/material.dart';

class RouterApp {
  static Future to({required BuildContext context, required Widget witget}) {
    return Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => witget),
    );
  }

  static void back({required BuildContext context}) {
    Navigator.pop(context);
  }
}
