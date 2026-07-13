//Importaciones
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

//Clase del boton
class AppButton extends StatelessWidget {
  //Variables
  final String text;
  final VoidCallback? onPressed;

  //Constructor
  const AppButton({super.key, required this.text, this.onPressed});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonWelcome,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(text),
      ),
    );
  }
}
