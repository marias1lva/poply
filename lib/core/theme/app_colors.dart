import 'package:flutter/material.dart';

// Cores do design system do Poply.

// Centralizar aqui evita valores de cor "soltos" espalhados pelas telas
// e facilita ajustar o design system inteiro em um único lugar.
class AppColors {
  AppColors._(); // impede que essa classe seja instanciada

  // Cores de marca
  static const Color primary = Color(0xFFFF5C8A); // rosa
  static const Color accent = Color(0xFFFFD84D); // amarelo

  // Pastéis
  static const Color pastelBlue = Color(0xFFB5E2FA);
  static const Color pastelPurple = Color(0xFFCFBAF0);
  static const Color pastelGreen = Color(0xFFB8F0CF);

  // Light mode
  static const Color lightBackground = Color(0xFFFAFAF7);
  static const Color lightText = Color(0xFF1A1A1A);

  // Dark mode
  static const Color darkBackground = Color(0xFF0F0F13);
  static const Color darkText = Color(0xFFF0EEE8);

  // Bordas e sombras (estilo neo-brutalista)
  static const Color borderLight = Color(0xFF1A1A1A);
  static const Color shadowLight = Color(0xFF1A1A1A);
  static const Color shadowDark = Color(0xFFFF5C8A); // sombra vira rosa no dark
}
