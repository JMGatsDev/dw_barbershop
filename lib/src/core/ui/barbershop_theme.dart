import 'package:dw_barbershop/src/core/ui/constants.dart';
import 'package:flutter/material.dart';

sealed class BarbershopTheme {
  static OutlineInputBorder _inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        borderSide: BorderSide(color: color, width: width),
      );

  static final _colorScheme = ColorScheme.fromSeed(
    seedColor: ColorsConstants.brow,
    primary: ColorsConstants.brow,
    onPrimary: Colors.white,
    surface: ColorsConstants.background,
    error: ColorsConstants.red,
  );

  static final _buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(14),
  );

  static const _buttonText = TextStyle(
    fontFamily: FontConstante.fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.2,
  );

  /// Tema do app (todas as telas, menos o login).
  static ThemeData themeData = ThemeData(
    useMaterial3: true,
    colorScheme: _colorScheme,
    scaffoldBackgroundColor: ColorsConstants.background,
    fontFamily: FontConstante.fontFamily,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: ColorsConstants.background,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: ColorsConstants.brow),
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: ColorsConstants.textDark,
        fontFamily: FontConstante.fontFamily,
      ),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: ColorsConstants.brow,
      selectionHandleColor: ColorsConstants.brow,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      labelStyle: const TextStyle(color: ColorsConstants.textMuted),
      floatingLabelStyle: const TextStyle(color: ColorsConstants.brow),
      hintStyle: const TextStyle(color: ColorsConstants.textMuted),
      prefixIconColor: ColorsConstants.textMuted,
      suffixIconColor: ColorsConstants.brow,
      border: _inputBorder(ColorsConstants.border),
      enabledBorder: _inputBorder(ColorsConstants.border),
      focusedBorder: _inputBorder(ColorsConstants.brow, 1.5),
      errorBorder: _inputBorder(ColorsConstants.red),
      focusedErrorBorder: _inputBorder(ColorsConstants.red, 1.5),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: ColorsConstants.brow,
        elevation: 0,
        minimumSize: const Size(0, 48),
        textStyle: _buttonText,
        shape: _buttonShape,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: ColorsConstants.brow, width: 1.2),
        foregroundColor: ColorsConstants.brow,
        minimumSize: const Size(0, 48),
        textStyle: _buttonText,
        shape: _buttonShape,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ColorsConstants.brow,
        textStyle: _buttonText.copyWith(fontSize: 14),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      side: const BorderSide(color: ColorsConstants.grey, width: 1.5),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titleTextStyle: const TextStyle(
        fontFamily: FontConstante.fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: ColorsConstants.textDark,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
    ),
  );

  static const _legacyInputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(8),
    ),
    borderSide: BorderSide(
      color: ColorsConstants.grey,
    ),
  );

  /// Tema original do app, mantido só na tela de login (pedido do dono).
  static ThemeData legacyThemeData = ThemeData(
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      iconTheme: IconThemeData(color: ColorsConstants.brow),
      backgroundColor: Colors.white,
      titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 18,
          color: Colors.black,
          fontFamily: FontConstante.fontFamily),
    ),
    useMaterial3: true,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      labelStyle: const TextStyle(
        color: ColorsConstants.grey,
      ),
      border: _legacyInputBorder,
      enabledBorder: _legacyInputBorder,
      focusedBorder: _legacyInputBorder,
      errorBorder: _legacyInputBorder.copyWith(
        borderSide: const BorderSide(
          color: ColorsConstants.red,
        ),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: ColorsConstants.brow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: ColorsConstants.brow, width: 1),
        foregroundColor: ColorsConstants.brow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    fontFamily: FontConstante.fontFamily,
  );
}
