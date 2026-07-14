//Importaciones
import 'package:flutter/material.dart';
import 'package:wininony/core/theme/app_button.dart';
import 'package:wininony/core/theme/app_colors.dart';
import 'package:wininony/core/theme/app_text_style.dart';
import 'package:wininony/presentation/auth/login_screen.dart';

//Clase VentanaBienvenida
class WelcomeWindow extends StatelessWidget {
  //Constructor
  const WelcomeWindow({super.key});

  @override
  //Construcción de la interfaz de usuario
  Widget build(BuildContext context) {
    //Declarar una variable para el tamaño de la pantalla
    final size = MediaQuery.of(context).size;

    //Retornar la interfaz de usuario
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,

            //Color General
            color: AppColors.background,
          ),

          //Curvas decorativas
          Positioned(
            bottom: -150,
            left: -90,
            child: Container(
              width: size.width * 1.3,
              height: 200,
              decoration: const BoxDecoration(
                color: AppColors.primaryApp,
                borderRadius: BorderRadius.only(topRight: Radius.circular(300)),
              ),
            ),
          ),

          //Visalizar contenido (obligatorio)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(
                children: [
                  const Spacer(),

                  //Logo del aplicativo
                  SizedBox(
                    height: 280,
                    child: Image.asset('assets/logo.png', fit: BoxFit.contain),
                  ),

                  //Espaciado
                  const SizedBox(height: 50),

                  // Nombre institución
                  const Text(
                    'INSTITUCIÓN EDUCATIVA',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.textTitle,
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    'WININONY',
                    textAlign: TextAlign.center,
                    style: AppTextStyle.textSubtitle,
                  ),

                  //Separador
                  const SizedBox(height: 50),

                  // Línea institucional
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 4,
                          color: AppColors.SecondaryApp,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 4,
                          color: AppColors.primaryApp,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 4,
                          color: AppColors.SecondaryApp,
                        ),
                      ),
                    ],
                  ),

                  //Searador
                  const SizedBox(height: 80),

                  // Botón principal
                  AppButton(
                    text: 'Iniciar Sesión',
                    onPressed: () {
                      print('Presiona >Iniciar Sesión');
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                  ),

                  //separador
                  const SizedBox(height: 30),

                  //Acerca de (Agregar Enlace o contenido)
                  GestureDetector(
                    onTap: () {
                      // Temporalmente deshabilitado
                    },
                    child: const Text(
                      'Acerca de',
                      style: AppTextStyle.textLink,
                    ),
                  ),

                  //Espaciador (Ocupa el rsto de la pantalla)
                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
