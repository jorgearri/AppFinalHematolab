import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:aplicacion/screens/home.dart';
import 'package:aplicacion/services/login.dart';

// Suponiendo que tienes estas dos pantallas definidas


class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Escucha los cambios en el estado de autenticación de Firebase
    return StreamBuilder<User?>(
      // 1. Especifica el stream que quieres escuchar (el estado de auth)
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 

        // 2. Comprueba el estado de la conexión del stream
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Muestra un indicador de carga mientras se determina el estado.
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // 3. Comprueba el resultado del stream
        if (snapshot.hasData && snapshot.data != null) {
          // El 'snapshot.data' contiene el objeto User, lo que significa
          // que **el usuario SÍ ha iniciado sesión**.
          // Muestra la pantalla principal.
          return const Home(); 
        } else {
          // 'snapshot.data' es null, lo que significa que **el usuario NO ha iniciado sesión**.
          // Muestra la pantalla de inicio de sesión (Login).
          return const RegisterPage(); 
        }
      },
    );
  }
}

// **Asegúrate** de usar este 'Wrapper' como la pantalla inicial (home) de tu MaterialApp.