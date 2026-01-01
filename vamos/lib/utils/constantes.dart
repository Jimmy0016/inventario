import 'package:flutter/material.dart';

/// 🎨 Colores principales
class AppColors {
  static const Color morado = Color(0xFF6A1B9A);
  static const Color moradoClaro = Color(0xFF9C27B0);
  static const Color negro = Colors.black87;
  static const Color blanco = Colors.white;
  static const Color gris = Colors.grey;
  static const Color fondo = Color(0xFFF5F5F5);
}

/// 🔤 Text Styles generales
class AppTextStyles {
  static const TextStyle titulo = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.morado,
  );

  static const TextStyle subtitulo = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.negro,
  );

  static const TextStyle normal = TextStyle(
    fontSize: 16,
    color: AppColors.negro,
  );

  static const TextStyle boton = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.blanco,
  );
}

/// 🧩 Constantes generales
class AppConstantes {
  static const String nombreApp = "Mi Inventario";
  static const String mensajeBienvenida = "¡Bienvenido a tu inventario!";
}
