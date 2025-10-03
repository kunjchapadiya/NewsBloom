import 'package:flutter/material.dart';

class UIComponent {
  static Widget customImage({
    required String img,
    double? width,
    double? height,
    BoxFit? fit,
  }) {
    return Image.asset(
      'assets/image/$img',
      width: width,
      height: height,
      fit: fit,
    );
  }

  static CustomeText({
    required String text,
    required Color color,
    required FontWeight fontweight,
    String? fontFamily,
    required double fontSize,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontFamily: fontFamily ?? "regular",
        fontWeight: fontweight,
        color: color,
      ),
    );
  }
}

