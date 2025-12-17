//de qui se podra configurar los datos el perfil
//de aqui se pondra un boton para registrar cita

import 'package:flutter/material.dart';
import 'package:aplicacion/screens/profile.dart';
import 'package:aplicacion/services/agendar_cita.dart';
import 'package:aplicacion/services/horas_disponibles.dart';
import 'package:aplicacion/screens/profileDta.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: FutureBuilder<AppUser?>(
          future: fetchUserData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data == null) {
              return const Center(
                child: Text(
                  "No se encontró información del usuario",
                  style: TextStyle(fontSize: 20),
                ),
              );
            }

            final user = snapshot.data!;  // AppUser

            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 40.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // FOTO DEL USUARIO
                      CircleAvatar(
                        radius: 74,
                     //  backgroundImage: NetworkImage(user.photoURL),
                        child: IconButton(
                          icon: const Icon(Icons.person, color: Colors.black),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => ProfileScreen()),
                            );
                            print('Botón de perfil presionado');
                          },
                        ),
                      ),
                      const SizedBox(height: 74),

                      // NOMBRE DEL USUARIO
                      Text(
                  'Hola : calixto',//  'Hola, ${user.name}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      const Text(
                        'AGENDA TU CITA DE MANERA FÁCIL',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Desde la comodidad de tu casa.',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () {
                          //<============ te lleva a la pantalla de registrar citas
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => CitaScreen()),
                          );
                          print('');
                        },
                        icon: const Icon(Icons.calendar_today),
                        label: const Text('Agendar cita'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 90),
                      const Text(
                        '¿Qué día puedo asistir?',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Días disponibles para tu próxima visita',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () {
                          //<============ te lleva a la pantalla horarios disponibles
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => HorasDisponibles()),
                          );
                          print('');
                        },
                        icon: const Icon(Icons.access_time),
                        label: const Text('Horario'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Center(
                        child: Text(
                          'Disponible las 24H',
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
       ),
      ),
    );
  }
}