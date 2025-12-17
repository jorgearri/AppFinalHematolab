import 'package:flutter/material.dart';
import 'package:aplicacion/services/method_pago.dart'; // Asegúrate de que la ruta sea correcta
import 'package:aplicacion/screens/listaServicios.dart';

class PantallaPago extends StatefulWidget {
  final String servicioSeleccionado;
  const PantallaPago({Key? key, required this.servicioSeleccionado}) : super(key: key);

  @override
  State<PantallaPago> createState() => _PantallaPagoState();
}

class _PantallaPagoState extends State<PantallaPago> {
  // Inicialización del servicio de pago
  final MetodoPagoService _pagoService = MetodoPagoService();
  
  // Clave global para el formulario
  final _formKey = GlobalKey<FormState>();

  // Controladores para los campos de texto
  final TextEditingController _cardNumberController = TextEditingController();
  // Eliminamos: final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _expiryDateController = TextEditingController();

  // Variables de estado
  EstadoPago _estadoPago = EstadoPago.Inicial;
  String _mensajePago = '';
  double _montoPagar = 100; // Monto de ejemplo

  // Función para manejar el proceso de pago
  void _iniciarPago() async {
    // 1. Validar el formulario
    if (_formKey.currentState!.validate()) {
      setState(() {
        _estadoPago = EstadoPago.Procesando;
        _mensajePago = 'Procesando tu pago... No cierres esta pantalla.';
      });

      // 2. Llamar al servicio de pago
      final resultado = await _pagoService.procesarPago(
        numeroTarjeta: _cardNumberController.text.trim(),
        // Eliminamos el CVV de la llamada
        fechaExpiracion: _expiryDateController.text.trim(),
        monto: _montoPagar,
      );

      // 3. Actualizar la interfaz de usuario con el resultado
      setState(() {
        _estadoPago = resultado;
        _mensajePago = _pagoService.mensaje;
      });

      // 4. Mostrar un diálogo o navegar a otra pantalla si es exitoso
      if (resultado == EstadoPago.Exitoso) {
        _mostrarResultadoDialogo(
          'Pago Exitoso', 
          _pagoService.mensaje, 
          Colors.green
        );
      } else if (resultado == EstadoPago.Fallido) {
        _mostrarResultadoDialogo(
          'Pago Fallido', 
          _pagoService.mensaje, 
          Colors.red
        );
      }
    }
  }

  // Función para mostrar un diálogo modal con el resultado
  void _mostrarResultadoDialogo(String titulo, String contenido, Color color) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                color == Colors.green ? Icons.check_circle : Icons.error, 
                color: color,
              ),
              const SizedBox(width: 10),
              Text(titulo, style: TextStyle(color: color)),
            ],
          ),
          content: Text(contenido),
          actions: <Widget>[
            TextButton(
              child: const Text('Aceptar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  // Función de construcción de un campo de texto del formulario
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int? maxLength,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLength: maxLength,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          counterText: "", // Ocultar el contador de longitud
        ),
        validator: validator ?? (value) {
          if (value == null || value.isEmpty) {
            return 'Este campo es obligatorio.';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Realizar Pago (Simulación Sin CVV)'), // problemas con el banco del cliente
        //necesita una cuenta bancaria del proveedor 
        //problemas de legalidad, checar eso.
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Título del monto
              Text(
                'Precio de anticipo: \$${_montoPagar.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const Divider(height: 30, thickness: 1),

              // Campo de Número de Tarjeta
              _buildTextField(
                controller: _cardNumberController,
                label: 'Número de Tarjeta',
                hint: 'XXXX XXXX XXXX XXXX',
                maxLength: 16,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.length < 16) {
                    return 'El número de tarjeta debe tener 16 dígitos.';
                  }
                  // Si ingresas un número que comienza con '1111', el pago FALLARÁ.
                  return null;
                },
              ),

              // Campo de Fecha de Expiración (dejamos este campo)
              _buildTextField(
                controller: _expiryDateController,
                label: 'Fecha Exp. (MM/AA)',
                hint: '12/25',
                maxLength: 5,
                keyboardType: TextInputType.datetime,
                validator: (value) {
                  if (value == null || !RegExp(r'^\d{2}\/\d{2}$').hasMatch(value)) {
                    return 'Formato MM/AA inválido.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

Container(
  width: double.infinity,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.green.shade100, 
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.green, width: 2),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "¡Estás por pagar el siguiente servicio!:",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
      const SizedBox(height: 12),
      Text(
        widget.servicioSeleccionado,
        style: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    ],
  ),
),
const SizedBox(height: 20),

ElevatedButton(
  onPressed: () async {
    // Mostrar animación de carga
    showDialog(
      context: context,
      barrierDismissible: false, // evita que se cierre al tocar fuera
      builder: (BuildContext context) {
        return Center(
          child: CircularProgressIndicator(
            color: Colors.green,
          ),
        );
      },
    );

    // Esperar 6 segundos
    await Future.delayed(const Duration(seconds: 6));

    // Cerrar el diálogo de carga
    Navigator.of(context).pop();

    // Mostrar aviso emergente en verde
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pago realizado con éxito , su cita Ha sido agendada y confirmada'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
      ),
    );
  },
  child: const Text("Pagar"),
),              
            ],
          ),
        ),
      ),
    );
  }
}
  
