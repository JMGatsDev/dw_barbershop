import 'package:flutter/material.dart';

sealed class ColorsConstants {
  static const brow = Color(0xFFB07B01);
  static const grey = Color(0xFF999999);
  static const greyLight = Color(0xFFE6E2E9);
  static const red = Color(0xFFEB1212);

  /// Fundo das telas: um off-white quente que combina com o dourado.
  static const background = Color(0xFFF8F6F2);

  /// Bordas e divisórias discretas.
  static const border = Color(0xFFE6E0D6);

  /// Texto principal e secundário.
  static const textDark = Color(0xFF1E1B16);
  static const textMuted = Color(0xFF7A7368);

  /// Fundo claro para destaques em dourado (avatares, chips).
  static const browLight = Color(0xFFF5EBD3);

  /// Fundo de opções indisponíveis (dias/horários fora do expediente).
  static const disabled = Color(0xFFEFECE7);
}

sealed class FontConstante {
  static const fontFamily = 'poppins';
}

sealed class ImageConstants {
  static const backgroundChair = 'assets/images/background_image_chair.jpg';
  static const imageLogo = 'assets/images/imgLogo.png';
  static const avatar = 'assets/images/avatar.png';
}
