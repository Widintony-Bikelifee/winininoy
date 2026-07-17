// Importaciones

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:wininony/core/firebase/firestore_service.dart';
import 'package:wininony/core/theme/app_button.dart';
import 'package:wininony/core/theme/app_text_style.dart';
import '../../core/theme/app_colors.dart';
import '../../shared/widgets/custom_text_field.dart';

// Clase Ventana de Inicio de Sesión
class LoginScreen extends StatefulWidget {
  // Constructor
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Estado de la pantalla de inicio de sesión
class _LoginScreenState extends State<LoginScreen> {
  // Variables

  final _formKey = GlobalKey<FormState>();

  final _idController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  // Métodos

  Future<void> testFirestore() async {
    try {
      print('Iniciando prueba Firestore...');

      final firestoreService = FirestoreService();

      final user = await firestoreService.getDocument(
        'users',
        'SewLbPgn4oWv4qXyJNs7ZmagyGz1',
      );

      print('Documento existe: ${user.exists}');
      print('Datos: ${user.data()}');
    } catch (e) {
      print('Error Firestore: $e');
    }
  }

  // Método para simular inicio de sesión
  void _login() {
    // Validar formulario
    if (!_formKey.currentState!.validate()) return;

    // Activar indicador de carga
    setState(() {
      _isLoading = true;
    });

    // Simular petición al servidor
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      _showSnackbar('Inicio de sesión exitoso', Colors.green);
    });
  }

  //Prueba conexión

  // Método para mostrar mensajes emergentes
  void _showSnackbar(String mensaje, Color color) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje, style: const TextStyle(fontSize: 14)),
        backgroundColor: color,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  //Interfaz

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Sección superior
              Expanded(
                flex: 4,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Imagen de fondo
                    Image.asset(
                      'assets/fondo.jpeg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(color: AppColors.primaryApp);
                      },
                    ),

                    // Capa oscura para mejorar lectura
                    Container(
                      color: const Color.fromARGB(
                        82,
                        202,
                        202,
                        202,
                      ).withValues(alpha: 0.55),
                    ),

                    // Contenido superior
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Logo
                          Image.asset(
                            'assets/logo.png',
                            height: 100,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                                  Icons.school,
                                  size: 100,
                                  color: Color.fromARGB(255, 5, 5, 5),
                                ),
                          ),

                          const SizedBox(height: 16),

                          // Nombre de la institución
                          const Text(
                            'WININONY',
                            textAlign: TextAlign.center,
                            style: AppTextStyle.textTitle,
                          ),

                          const SizedBox(height: 8),

                          // Descripción
                          const Text(
                            'Sistema de Administración Educativa',
                            textAlign: TextAlign.center,
                            style: AppTextStyle.textSubtitle,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Sección Inferior
              Expanded(
                flex: 5,
                child: Transform.translate(
                  offset: const Offset(0, -10),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 12),

                          // Título formulario
                          const Text(
                            'Iniciar Sesión',
                            textAlign: TextAlign.center,
                            style: AppTextStyle.textTitle,
                          ),

                          const SizedBox(height: 30),

                          // Campo cédula
                          CustomTextField(
                            label: 'Cédula',
                            controller: _idController,
                            keyboardType: TextInputType.number,
                            prefixIcon: const Icon(
                              Icons.badge,
                              color: AppColors.textSecondary,
                            ),
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) {
                                return 'Ingrese número de identificación válido';
                              }

                              if (!RegExp(r'^[0-9]+$').hasMatch(val.trim())) {
                                return 'Solo se permiten números';
                              }

                              return null;
                            },
                          ),

                          const SizedBox(height: 16),

                          // Campo contraseña
                          CustomTextField(
                            label: 'Contraseña',
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            prefixIcon: const Icon(
                              Icons.lock,
                              color: AppColors.textSecondary,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: AppColors.textSecondary,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return 'Ingrese una contraseña válida';
                              }

                              if (val.length < 6) {
                                return 'Mínimo 6 caracteres';
                              }

                              return null;
                            },
                          ),

                          //Separador
                          const SizedBox(height: 1),

                          // Recuperar contraseña
                          Align(
                            alignment: Alignment.center,
                            child: TextButton(
                              onPressed: () {
                                // TODO: Recuperar contraseña
                              },
                              child: const Text('¿Olvidó su contraseña?'),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Botón ingresar
                          _isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : AppButton(
                                  text: 'Ingresar',
                                  onPressed: testFirestore,
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
