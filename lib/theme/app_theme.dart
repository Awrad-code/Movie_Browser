import 'package:flutter/material.dart';

const _border = Color(0xFF49454F);
const _primary = Color(0xFFD0BCFF);

OutlineInputBorder _outline(Color color) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(16),
  borderSide: BorderSide(color: color),
);

final appTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.deepPurple,
    brightness: Brightness.dark,
  ).copyWith(
    primary: _primary,
    onPrimary: const Color(0xFF381E72),
    surface: const Color(0xFF141218),
  ),
  scaffoldBackgroundColor: const Color(0xFF141218),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF211F26),
    prefixIconColor: _primary,
    border: _outline(_border),
    enabledBorder: _outline(_border),
    focusedBorder: _outline(_primary),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(54),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  ),
);