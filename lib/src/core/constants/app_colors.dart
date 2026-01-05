// Archivo: lib/src/core/constants/app_colors.dart
import 'package:flutter/material.dart';

/// Paleta de colores de la aplicación
/// Combinación de cian, azul, negro y blanco
class AppColors {
  static const Color primary = Color(0xFF00BCD4); // Cian principal
  static const Color primaryDark = Color(0xFF0097A7); // Cian oscuro
  static const Color primaryLight = Color(0xFFB2EBF2); // Cian claro

  static const Color secondary = Color(0xFF2196F3); // Azul secundario
  static const Color secondaryDark = Color(0xFF1976D2); // Azul oscuro
  static const Color secondaryLight = Color(0xFFBBDEFB); // Azul claro

  static const Color accent = Color(0xFF03DAC6); // Cian accent

  // Colores de fondo
  static const Color background = Color(0xFFFFFFFF); // Blanco
  static const Color backgroundLight = Color(0xFFF5F5F5); // Gris muy claro
  static const Color backgroundDark = Color(0xFF121212); // Negro/gris oscuro

  // Colores de texto
  static const Color textPrimary =
      Color(0xFF212121); // Negro para texto principal
  static const Color textSecondary =
      Color(0xFF757575); // Gris para texto secundario
  static const Color textLight =
      Color(0xFFFFFFFF); // Blanco para texto en fondos oscuros
  static const Color textMuted =
      Color(0xFFBDBDBD); // Gris claro para texto mutado

  // Colores de superficie
  static const Color surface = Color(0xFFFFFFFF); // Blanco
  static const Color surfaceDark = Color(0xFF1E1E1E); // Gris muy oscuro

  // Colores de sombra
  static const Color shadow = Color(0xFF000000); // Negro para sombras
  static const Color shadowLight =
      Color(0xFF424242); // Gris para sombras suaves

  // Colores de estado
  static const Color success =
      Color(0xFF4CAF50); // Verde (mantenemos para éxito)
  static const Color warning =
      Color(0xFFFFC107); // Ámbar (mantenemos para advertencias)
  static const Color error =
      Color(0xFFF44336); // Rojo (mantenemos para errores)

  // Colores adicionales para la paleta
  static const Color overlay = Color(0x80000000); // Negro semi-transparente
  static const Color divider = Color(0xFFE0E0E0); // Gris claro para divisores

  // Gradientes
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
