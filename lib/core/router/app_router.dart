//Importaciones
import 'package:flutter/material.dart';
import 'package:wininony/presentation/welcome_window.dart';

//Clase rutas
class AppRouter {
  //Metodo para obtener las rutas
  static Widget getDashboardRol(String rol) {
    switch (rol) {
      case 'secretary':
        print('Es ventana de secretaría'); //
        return const WelcomeWindow(); //
      default:
        return const WelcomeWindow();
    }
  }
}
