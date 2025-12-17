// mostrar lista de servicios o examens clinicos que puede escoger el cliente
import 'package:flutter/material.dart';
import 'package:aplicacion/screens/screen_pago.dart';



class LaboratorioClinicoPage extends StatefulWidget {
  
  @override
  _LaboratorioClinicoPageState createState() => _LaboratorioClinicoPageState();
}

class _LaboratorioClinicoPageState extends State<LaboratorioClinicoPage> {
  // Lista con 100 servicios de laboratorio clínico
  final List<String> servicios = [
    "Biometría hemática",
    "Química sanguínea de 6 elementos",
    "Química sanguínea de 12 elementos",
    "Perfil hepático",
    "Perfil renal",
    "Perfil tiroideo",
    "Perfil lipídico",
    "Glucosa en sangre",
    "Colesterol total",
    "Triglicéridos",
    "HDL colesterol",
    "LDL colesterol",
    "Prueba de embarazo (β-HCG)",
    "Examen general de orina",
    "Urocultivo",
    "Coprológico",
    "Coprocultivo",
    "Prueba de VIH",
    "Prueba de hepatitis B",
    "Prueba de hepatitis C",
    "Prueba de sífilis (VDRL)",
    "Prueba de dengue",
    "Prueba de influenza",
    "Prueba de COVID-19 PCR",
    "Prueba rápida de antígenos COVID-19",
    "Hemoglobina glicosilada (HbA1c)",
    "Prueba de tolerancia a la glucosa",
    "Insulina basal",
    "Proteína C reactiva",
    "Velocidad de sedimentación globular",
    "Factor reumatoide",
    "Anticuerpos antinucleares (ANA)",
    "Prueba de embarazo en orina",
    "Cultivo de secreción vaginal",
    "Cultivo de secreción uretral",
    "Cultivo de exudado faríngeo",
    "Cultivo de exudado nasal",
    "Cultivo de exudado ótico",
    "Cultivo de exudado ocular",
    "Prueba de estreptococo",
    "Prueba de tuberculosis (PPD)",
    "Prueba de malaria",
    "Prueba de toxoplasmosis",
    "Prueba de rubéola",
    "Prueba de citomegalovirus",
    "Prueba de herpes simple",
    "Prueba de varicela zóster",
    "Prueba de chagas",
    "Prueba de brucelosis",
    "Prueba de leptospirosis",
    "Prueba de fiebre tifoidea",
    "Prueba de parásitos en heces",
    "Prueba de sangre oculta en heces",
    "Prueba de amilasa",
    "Prueba de lipasa",
    "Prueba de bilirrubinas",
    "Prueba de albúmina",
    "Prueba de proteínas totales",
    "Prueba de creatinina",
    "Prueba de ácido úrico",
    "Prueba de electrolitos (Na, K, Cl)",
    "Prueba de calcio",
    "Prueba de fósforo",
    "Prueba de magnesio",
    "Prueba de hierro sérico",
    "Prueba de ferritina",
    "Prueba de transferrina",
    "Prueba de vitamina B12",
    "Prueba de ácido fólico",
    "Prueba de vitamina D",
    "Prueba de hormona TSH",
    "Prueba de hormona T3",
    "Prueba de hormona T4",
    "Prueba de prolactina",
    "Prueba de testosterona",
    "Prueba de estradiol",
    "Prueba de progesterona",
    "Prueba de hormona luteinizante (LH)",
    "Prueba de hormona folículo estimulante (FSH)",
    "Prueba de cortisol",
    "Prueba de ACTH",
    "Prueba de hormona de crecimiento",
    "Prueba de PSA total",
    "Prueba de PSA libre",
    "Prueba de marcadores tumorales (CEA, CA-125, CA-19-9)",
    "Prueba de alfa-fetoproteína",
    "Prueba de beta-2 microglobulina",
    "Prueba de inmunoglobulinas (IgA, IgG, IgM)",
    "Prueba de electroforesis de proteínas",
    "Prueba de gases en sangre arterial",
    "Prueba de coagulograma",
    "Tiempo de protrombina (TP)",
    "Tiempo parcial de tromboplastina (TPT)",
    "INR",
    "Prueba de fibrinógeno",
    "Prueba de dímero D",
    "Prueba de grupo sanguíneo y factor Rh",
    "Prueba de compatibilidad sanguínea (crossmatch)",
    "Prueba de anticuerpos irregulares",
    "Prueba de tipificación HLA",
    "Prueba de carga viral (VIH, Hepatitis)",
    "Prueba de PCR para bacterias específicas",
    "Prueba de secuenciación genética básica"
  ];

  // Lista filtrada
  List<String> serviciosFiltrados = [];

  // Variable para guardar el servicio seleccionado
  String? servicioSeleccionado;

  @override
  void initState() {
    super.initState();
    serviciosFiltrados = List.from(servicios); // Inicialmente muestra todos
  }

  // Función para filtrar la lista según la búsqueda
  void filtrarServicios(String query) {
    final resultados = servicios.where((servicio) {
      return servicio.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      serviciosFiltrados = resultados;
    });
  }

  // Función para manejar la selección con confirmación y toggle
  Future<void> seleccionarServicio(String servicio) async {
    // Si ya está seleccionado, preguntamos si quiere desmarcarlo
    if (servicioSeleccionado == servicio) {
      bool? confirmarDeseleccion = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("¿Deseleccionar?"),
          content: Text("¿Quieres deseleccionar el servicio:\n'$servicio'?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancelar"),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Sí, deseleccionar"),
            ),
          ],
        ),
      );

      if (confirmarDeseleccion == true) {
        setState(() {
          servicioSeleccionado = null;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Servicio deseleccionado"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return; // Salimos, no hacemos nada más
    }

    // Si es un servicio diferente, preguntamos confirmación para seleccionarlo
  bool? confirmarSeleccion = await showDialog<bool>(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text("Confirmar selección"),
    content: Text("¿Deseas seleccionar el servicio:\n'$servicio'?"),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context, false),
        child: const Text("Cancelar"),
      ),
      TextButton(
        onPressed: () => Navigator.pop(context, true), // Solo cierra el diálogo
        child: const Text(
          "Sí, seleccionar e ir al pago",
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
      ),
    ],
  ),
);

if (confirmarSeleccion == true) {
  setState(() {
    servicioSeleccionado = servicio;
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text("Servicio seleccionado: $servicio"),
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 2),
    ),
  );

  // Navegar a la pantalla de pago
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => PantallaPago(servicioSeleccionado: servicio),
    ),
  );
}
  }
  @override
Widget build(BuildContext context) {
  return Scaffold(
    // ← UN SOLO appBar, con leading y actions personalizados
    appBar: AppBar(
      title: const Text("Servicios de Laboratorio"),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context), // Cancela y vuelve
      ),
      actions: [
        TextButton(
          onPressed: servicioSeleccionado == null
              ? null // desactivado si no hay selección
              : () => Navigator.pop(context, servicioSeleccionado), // devuelve el seleccionado
          child: const Text(
            "Aceptar",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    ),
    body: Column(
      children: [
        // Barra de búsqueda
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: const InputDecoration(
              labelText: "Buscar servicio",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: filtrarServicios,
          ),
        ),

        // Lista de servicios filtrados
        Expanded(
          child: ListView.builder(
            itemCount: serviciosFiltrados.length,
            itemBuilder: (context, index) {
              final servicio = serviciosFiltrados[index];
              final isSelected = servicioSeleccionado == servicio;

              return ListTile(
                title: Text(servicio),
                trailing: isSelected
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : const Icon(Icons.radio_button_unchecked, color: Colors.grey),
                onTap: () => seleccionarServicio(servicio),
              );
            },
          ),
        ),

        // Resumen del servicio seleccionado
        if (servicioSeleccionado != null)
          Container(
            width: double.infinity,
            color: Colors.blue.shade50,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "Seleccionado: $servicioSeleccionado",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
  }

  