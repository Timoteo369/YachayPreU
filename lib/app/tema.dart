import 'package:material_ui/material_ui.dart';

abstract final class Colores {
  static const verde = Color(0xff257f77);
  static const tinta = Color(0xff20354b);
  static const secundario = Color(0xff546a80);
  static const fondo = Color(0xfff7f8f5);
  static const borde = Color(0xffdbe8e6);
  static const menta = Color(0xffe5f3ef);
  static const crema = Color(0xfffff2d5);
  static const oro = Color(0xffdfa950);
}

final tema = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: Colores.verde).copyWith(
    primary: const Color(0xff207970),
    onPrimary: Colors.white,
    surface: Colores.fondo,
    onSurface: Colores.tinta,
    onSurfaceVariant: Colores.secundario,
    outlineVariant: Colores.borde,
  ),
  scaffoldBackgroundColor: Colores.fondo,
  textTheme: const TextTheme(
    titleLarge: TextStyle(
      fontSize: 22,
      height: 1.22,
      fontWeight: FontWeight.w700,
      color: Colores.tinta,
    ),
    titleMedium: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: Colores.tinta,
    ),
    bodyMedium: TextStyle(fontSize: 14, height: 1.5, color: Colores.secundario),
    bodySmall: TextStyle(fontSize: 13, height: 1.4, color: Colores.secundario),
    labelMedium: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.bold,
      color: Colores.tinta,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    hintStyle: const TextStyle(fontSize: 14, color: Colores.secundario),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    errorMaxLines: 5,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Colores.borde),
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size(0, 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      textStyle: const TextStyle(
        fontFamily: "Roboto",
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      backgroundColor: Colors.white,
      minimumSize: const Size(0, 48),
      side: const BorderSide(color: Colores.borde),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      textStyle: const TextStyle(
        fontFamily: "Roboto",
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      minimumSize: const Size(48, 48),
      padding: const EdgeInsets.symmetric(vertical: 8),
      textStyle: const TextStyle(
        fontFamily: "Roboto",
        fontSize: 13,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
);
