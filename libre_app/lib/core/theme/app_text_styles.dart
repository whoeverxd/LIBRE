import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._(); // el constructor

  static const display = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    fontFamily: 'HankenGrotesk', // tipografia escogida de prueba
  );

  static const headline = TextStyle(fontFamily: 'HankenGrotesk', fontSize: 16);

  static const body = TextStyle(fontFamily: "PlusJakartaSans", fontSize: 16);

  static const label = TextStyle(
    fontFamily: 'HankenGrotesk',
    fontSize: 14,
    letterSpacing: .7,
    fontWeight: FontWeight.w600,
  );
}
