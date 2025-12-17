import 'package:aplicacion/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:aplicacion/services/login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'firebase_options.dart';
import 'package:aplicacion/services/horas_disponibles.dart';
import 'package:aplicacion/services/statusAccount.dart';
import 'package:intl/intl.dart';
import 'package:aplicacion/screens/screen_pago.dart';
import 'package:aplicacion/screens/listaServicios.dart';
// En tu main.dart:
void main() async {
  // Inicializa la localización para fechas en español
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es', null); 
  Intl.defaultLocale = 'es';
  // 1. Inicializa Flutter y Firebase
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp()); // 2. Llama a MyApp
}

class MyApp extends StatelessWidget {
  // ...
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

    //home:  LaboratorioClinicoPage(),
     // home: PantallaPago(servicioSeleccionado: ''),
      home: const RegisterPage(),
     //home: const Wrapper(), // El punto de partida ES el Wrapper, nota checar si es un metodo o pantalla no lo estas poniedno bien 
    );
  }
}

