import 'package:flutter/material.dart';

class PantallaDeCargaConfirmacionTipo extends StatelessWidget {
  final String mensaje;
  final IconData icono;
  final Color color;

  const PantallaDeCargaConfirmacionTipo({
    Key? key,
    this.mensaje = "Confirmando acción...",
    this.icono = Icons.check_circle,
    this.color = Colors.green,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.7),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
            const SizedBox(height: 20),
            Icon(icono, size: 50, color: color),
            const SizedBox(height: 10),
            Text(
              mensaje,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}