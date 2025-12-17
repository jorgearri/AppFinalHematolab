import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:aplicacion/screens/listaServicios.dart';
//import 'firebase_op';  <= arreglar esto, solo falta ejecutar el comando firebase login

class CitaScreen extends StatefulWidget {
  const CitaScreen({super.key});

  @override
  State<CitaScreen> createState() => _CitaScreenState();
}

class _CitaScreenState extends State<CitaScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  //cronograma de horas
  final List<String> timeSlots = [
    '7H - 8H', '8H - 9H', '9H - 10H', '10H - 11H',
    '11H - 12H', '12H - 13H', '13H - 14H', '14H - 15H',
    '15H - 16H', '16H - 17H', '17H - 18H', '18H - 19H',
  ]; 



    
//metodo conectado con la base de datos
 // mostrar horas disponibles segun la base de datos
  final Map<String, bool> availability = {
  
  '7H - 8H': true,
  '8H - 9H': true,
  '9H - 10H': true,
  '10H - 11H': true,
  '11H - 12H': true,
  '12H - 13H': true,
  '13H - 14H': true,
  '14H - 15H': true,
  '15H - 16H': true,
  '16H - 17H': true,
  '17H - 18H': true,
  '18H - 19H': true,
};
  

  String? selectedSlot;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              calendarStyle: const CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.orangeAccent,
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.blueAccent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Seleccione la hora en la que desee asistir',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                itemCount: timeSlots.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columnas
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  final slot = timeSlots[index];
                  final isAvailable = availability[slot] ?? false;
                  final isSelected = selectedSlot == slot;

                  return GestureDetector(
                    onTap: isAvailable
                        ? () => setState(() => selectedSlot = slot)
                        : null,
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isAvailable
                            ? (isSelected ? Colors.green[700] : Colors.green)
                            : Colors.grey[400],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected ? Colors.black : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Text(
                        slot,
                        style: TextStyle(
                          color: isAvailable ? Colors.white : Colors.black54,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            if (selectedSlot != null)
              Text(
                'Hora seleccionada: $selectedSlot',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
  padding: const EdgeInsets.all(16.0),
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue, // Color azul
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    onPressed: () {
      if (selectedSlot != null) {
        // Guardar la cita
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cita guardada para $selectedSlot')),
        );

        // Enviar a la lista de servicios (LaboratorioClinicoPage)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LaboratorioClinicoPage(),
          ),
        );
      } else {
        // Si no hay selección, mostramos aviso
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Debes seleccionar un horario antes de guardar'),
            backgroundColor: Colors.red,
          ),
        );
      }
    },


    // poner funcionalidad de guardar cita 
    child: const Text(
      'Guardar Cita',
      style: TextStyle(fontSize: 18, color: Colors.white),
    ),
  ),
),
    );
  }
}