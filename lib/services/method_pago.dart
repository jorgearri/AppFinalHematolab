// Importamos la librería de Dart para trabajar con futuros y retrasos
import 'dart:async';

/// Define los posibles resultados de una transacción de pago.
enum EstadoPago {
  Inicial,
  Procesando,
  Exitoso,
  Fallido,
}

/// Servicio encargado de manejar la lógica de procesamiento de pagos.
class MetodoPagoService {
  // Simulación de una base de datos o estado en tiempo real.
  EstadoPago _estadoActual = EstadoPago.Inicial;
  String _mensaje = '';

  EstadoPago get estadoActual => _estadoActual;
  String get mensaje => _mensaje;

  /// Simula el procesamiento de un pago SIN CVV.
  ///
  /// NOTA: En un entorno real, la omisión del CVV causaría que el pago sea rechazado.
  Future<EstadoPago> procesarPago({
    required String numeroTarjeta,
    required String fechaExpiracion, // El CVV ha sido removido
    required double monto,
  }) async {
    _estadoActual = EstadoPago.Procesando;
    print('Iniciando procesamiento de pago por \$$monto...');

    // Simulamos un retraso de 3 segundos para el proceso de pago.
    await Future.delayed(const Duration(seconds: 3));

    // Lógica de simulación:
    // Verificar si el número de tarjeta es "1111" para simular un fallo.
    if (numeroTarjeta.startsWith('1111')) {
      _estadoActual = EstadoPago.Fallido;
      _mensaje = 'Pago rechazado. Por favor, verifica los datos de tu tarjeta.';
      print('Pago Fallido. Número de tarjeta simulado para error.');
      return _estadoActual;
    }

    // Simular éxito en cualquier otro caso.
    _estadoActual = EstadoPago.Exitoso;
    _mensaje = '¡El pago de \$$monto ha sido procesado exitosamente!';
    print('Pago Exitoso.');
    return _estadoActual;
  }
}