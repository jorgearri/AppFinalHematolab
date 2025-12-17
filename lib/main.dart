import 'package:aplicacion/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:aplicacion/services/login.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'firebase_options.dart';
import 'package:aplicacion/services/horas_disponibles.dart';
import 'package:aplicacion/services/statusAccount.dart';

// En tu main.dart:
void main() async {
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
      // ...
      home: const Wrapper(), // 3. El punto de partida ES el Wrapper
    );
  }
}

