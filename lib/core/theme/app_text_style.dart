//Importaciones
import 'package:flutter/material.dart';
import 'package:wininony/core/theme/app_colors.dart';

//clase estilos y tamaños de letra de la aplicación
class AppTextStyle {
  //Titulos
  static const textTitle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  //Subtitulos
  static const textSubtitle = TextStyle(
    fontSize: 20,
    color: AppColors.textSecondary,
  );
  //Texto Botones
  static const textButton = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w400,
    color: Colors.white70,
  );
  //Texto links
  static const textLink = TextStyle(
    fontSize: 16,
    color: Color.fromARGB(255, 4, 5, 4),
    decoration: TextDecoration.underline,
  );
}
