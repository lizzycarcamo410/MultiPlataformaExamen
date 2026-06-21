import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registro de Vehículos',
      debugShowCheckedModeBanner: false, // Quita la cinta de "Debug"
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFEFF7F6),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00796B),
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      home: const VehiculoScreen(),
    );
  }
}

// Modelo simple para representar un vehículo
class Vehiculo {
  final String placa;
  final String marca;
  final String modelo;
  final String anio;

  Vehiculo({
    required this.placa,
    required this.marca,
    required this.modelo,
    required this.anio,
  });
}

class VehiculoScreen extends StatefulWidget {
  const VehiculoScreen({super.key});

  @override
  State<VehiculoScreen> createState() => _VehiculoScreenState();
}

class _VehiculoScreenState extends State<VehiculoScreen> {
  // Controladores para los 4 campos de entrada
  final TextEditingController _placaController = TextEditingController();
  final TextEditingController _marcaController = TextEditingController();
  final TextEditingController _modeloController = TextEditingController();
  final TextEditingController _anioController = TextEditingController();

  // Lista en memoria que almacena los vehículos registrados
  final List<Vehiculo> _vehiculos = [];

  // Función que valida y registra un vehículo
  void _registrarVehiculo() {
    final placa = _placaController.text.trim();
    final marca = _marcaController.text.trim();
    final modelo = _modeloController.text.trim();
    final anio = _anioController.text.trim();

    // Validación 1: ningún campo vacío
    if (placa.isEmpty || marca.isEmpty || modelo.isEmpty || anio.isEmpty) {
      _mostrarMensaje('Todos los campos son obligatorios.');
      return;
    }

    // Validación 2: el año debe ser numérico
    if (int.tryParse(anio) == null) {
      _mostrarMensaje('El año debe contener únicamente valores numéricos.');
      return;
    }

    // Validación 3: no se permiten placas duplicadas (sin distinguir mayúsculas/minúsculas)
    final placaExiste = _vehiculos.any(
      (v) => v.placa.toLowerCase() == placa.toLowerCase(),
    );
    if (placaExiste) {
      _mostrarMensaje('Ya existe un vehículo registrado con esa placa.');
      return;
    }

    // Si todas las validaciones pasan, se agrega el vehículo a la lista
    setState(() {
      _vehiculos.add(
        Vehiculo(placa: placa, marca: marca, modelo: modelo, anio: anio),
      );
    });

    // Limpiar los campos del formulario
    _placaController.clear();
    _marcaController.clear();
    _modeloController.clear();
    _anioController.clear();

    _mostrarMensaje('Vehículo registrado correctamente.');
  }

  // Muestra un mensaje informativo mediante un SnackBar
  void _mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), duration: const Duration(seconds: 2)),
    );
  }

  @override
  void dispose() {
    _placaController.dispose();
    _marcaController.dispose();
    _modeloController.dispose();
    _anioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Vehículos')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---------- FORMULARIO ----------
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(
                  0xFFB2DFDB,
                ), // fondo verde claro de la tarjeta
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Datos del vehículo',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF004D40),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _placaController,
                    decoration: InputDecoration(
                      labelText: 'Placa',
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(Icons.confirmation_number),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _marcaController,
                    decoration: InputDecoration(
                      labelText: 'Marca',
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(Icons.directions_car),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _modeloController,
                    decoration: InputDecoration(
                      labelText: 'Modelo',
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(Icons.build),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _anioController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Año',
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: const Icon(Icons.calendar_today),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Botón grande, centrado y visible (no estirado a todo el ancho)
                  Center(
                    child: SizedBox(
                      width: 220,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: _registrarVehiculo,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00796B),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        child: const Text(
                          'Registrar Vehículo',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            const Divider(thickness: 1),
            const SizedBox(height: 12),

            // ---------- TABLA DE REGISTROS ----------
            const Text(
              'Vehículos registrados',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _vehiculos.isEmpty
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'Aún no hay vehículos registrados.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      headingRowColor: WidgetStateProperty.all(
                        const Color(0xFF00796B),
                      ),
                      headingTextStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      dataRowColor: WidgetStateProperty.resolveWith(
                        (states) => Colors.white,
                      ),
                      columns: const [
                        DataColumn(label: Text('Placa')),
                        DataColumn(label: Text('Marca')),
                        DataColumn(label: Text('Modelo')),
                        DataColumn(label: Text('Año')),
                      ],
                      rows: _vehiculos
                          .map(
                            (v) => DataRow(
                              cells: [
                                DataCell(Text(v.placa)),
                                DataCell(Text(v.marca)),
                                DataCell(Text(v.modelo)),
                                DataCell(Text(v.anio)),
                              ],
                            ),
                          )
                          .toList(),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
