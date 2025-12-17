import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HorasDisponibles extends StatefulWidget {
  const HorasDisponibles({super.key});

  @override
  State<HorasDisponibles> createState() => _HorasDisponiblesState();
}

class _HorasDisponiblesState extends State<HorasDisponibles> {
  // Lista para almacenar las franjas horarias generadas
  final List<String> _availableTimes = [];
  // Estado para rastrear la hora seleccionada
  String? _selectedTime;
  // Fecha actual para mostrar en el encabezado
  final DateTime _currentDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    _generateTimeSlots();
  }

  // Función para generar las franjas horarias de 7:00 a 19:00
  void _generateTimeSlots() {
    // 7:00 AM (inicio)
    DateTime time = DateTime(_currentDay.year, _currentDay.month, _currentDay.day, 7, 0);
    // 7:00 PM (fin)
    final DateTime endTime = DateTime(_currentDay.year, _currentDay.month, _currentDay.day, 19, 0);

    // Formateador para mostrar la hora en formato 12 horas (ej: 07:00 AM)
    final DateFormat formatter = DateFormat('h:mm a');

    while (time.isBefore(endTime) || time.isAtSameMomentAs(endTime)) {
      _availableTimes.add(formatter.format(time));
      // Avanza 30 minutos
      time = time.add(const Duration(minutes: 30));
    }
  }

  // Función para manejar la selección de una hora
  void _selectTime(String time) {
    setState(() {
      // Si la hora ya estaba seleccionada, la deselecciona. Si no, la selecciona.
      _selectedTime = _selectedTime == time ? null : time;

      // Aquí podrías agregar la lógica para guardar la hora seleccionada,
      // por ejemplo: print('Hora seleccionada: $_selectedTime');
    });
  }

  @override
  Widget build(BuildContext context) {
    // Formateador para mostrar el día actual
    final DateFormat dayFormatter = DateFormat('EEEE, d MMMM', 'es'); // Usa 'es' para español

    return Scaffold(
      appBar: AppBar(
        // Este es el Leading (botón de regreso)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Regresa a la pantalla anterior
          },
        ),
        title: const Row(
          children: [
            Icon(Icons.bloodtype, color: Colors.redAccent),
            SizedBox(width: 8),
            Text('HematoLab', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selecciona una hora para hoy:',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              dayFormatter.format(_currentDay),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[700]),
            ),
            const Divider(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columnas para el diseño de cuadrícula
                  childAspectRatio: 2.5, // Proporción de aspecto de cada elemento
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: _availableTimes.length,
                itemBuilder: (context, index) {
                  final time = _availableTimes[index];
                  final isSelected = _selectedTime == time;

                  return GestureDetector(
                    onTap: () => _selectTime(time),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.redAccent : Colors.white,
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(
                          color: isSelected ? Colors.red.shade700 : Colors.grey.shade300,
                          width: 2,
                        ),
                        boxShadow: [
                          if (isSelected)
                            BoxShadow(
                              color: Colors.redAccent.withOpacity(0.3),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: Text(
                        time,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.red.shade700,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Botón de confirmación (opcional, pero útil)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedTime != null
                      ? () {
                          // Acción al confirmar la hora seleccionada
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Cita confirmada para: $_selectedTime'),
                            ),
                          );
                        }
                      : null, // Deshabilitado si no hay hora seleccionada
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text(
                    'Confirmar Hora',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}