import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';
import 'package:proyectoui_ux/screens/citasmenu.dart';

class Crearconsulta extends StatefulWidget {
  final int userId;

  const Crearconsulta({
    super.key,
    required this.userId,
  });

  @override
  State<Crearconsulta> createState() => _CrearconsultaState();
}

class _CrearconsultaState extends State<Crearconsulta> {
  final _motivoController = TextEditingController();
  final _notasController = TextEditingController();
  final _fechaController = TextEditingController();

  final SqliteHandeler _dbHandler = SqliteHandeler();
  bool _saving = false;

  @override
  void dispose() {
    _motivoController.dispose();
    _notasController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  Future<void> _guardarConsulta() async {
    final motivo = _motivoController.text.trim();
    final notas = _notasController.text.trim();
    final fecha = _fechaController.text.trim();

    if (motivo.isEmpty || fecha.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Motivo y fecha son obligatorios'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final db = await _dbHandler.getDb();

      // 1. Asegurar historial para este usuario
      final hist = await db.query(
        'historial',
        where: 'usuario_id = ?',
        whereArgs: [widget.userId],
      );

      int historialId;
      if (hist.isEmpty) {
        historialId = await db.insert('historial', {
          'usuario_id': widget.userId,
        });
      } else {
        historialId = hist.first['id'] as int;
      }

      // 2. Insertar consulta
      await db.insert('consulta', {
        'historial_id': historialId,
        'doctor_id': null,           // si luego usas doctores, aquí lo ajustas
        'motivo': motivo,
        'exploracion': notas,
        'temperatura': null,
        'frecuencia_cardiaca': null,
        'frecuencia_respiratoria': null,
        'saturacion': null,
        'tension_sistolica': null,
        'tension_diastolica': null,
        'fecha': fecha,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Consulta guardada correctamente'),
          backgroundColor: Colors.green,
        ),
      );

      // volver a la lista de citas
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Citasmenu(userId: widget.userId),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar la consulta: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => _saving = false);
  }

  @override
  Widget build(BuildContext context) {
    final double vh = MediaQuery.of(context).size.height;
    final double containerH = math.max(vh, 844);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 390,
              child: Container(
                width: 390,
                height: containerH,
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  gradient: const SweepGradient(
                    center: Alignment(0, -0.37),
                    startAngle: -4.62,
                    endAngle: 1.66,
                    colors: [Color(0xFF32E0C4), Color(0xFF0D7377)],
                    stops: [0.14, 0.91],
                    transform: GradientRotation(-4.62),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: Stack(
                  children: [
                    // fondo blanco
                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 739,
                        decoration: const BoxDecoration(color: Colors.white),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // back
                              IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(Icons.arrow_back),
                                color: const Color(0xFF32E0C4),
                              ),
                              const SizedBox(height: 8),
                              const Center(
                                child: Text(
                                  'Crear consulta',
                                  style: TextStyle(
                                    color: Color(0xFF333333),
                                    fontSize: 24,
                                    fontFamily: 'Comfortaa',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              const Text(
                                'Motivo de la consulta*',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF212121),
                                ),
                              ),
                              const SizedBox(height: 4),
                              _inputBox(
                                controller: _motivoController,
                                maxLines: 2,
                                hint: 'Ej: Dolor de cabeza desde hace 3 días',
                              ),
                              const SizedBox(height: 16),

                              const Text(
                                'Fecha*',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF212121),
                                ),
                              ),
                              const SizedBox(height: 4),
                              _inputBox(
                                controller: _fechaController,
                                hint: 'DD/MM/AAAA',
                                keyboardType: TextInputType.datetime,
                              ),
                              const SizedBox(height: 16),

                              const Text(
                                'Notas / Exploración',
                                style: TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF212121),
                                ),
                              ),
                              const SizedBox(height: 4),
                              _inputBox(
                                controller: _notasController,
                                maxLines: 5,
                                hint:
                                    'Describe síntomas, hallazgos o indicaciones...',
                              ),
                              const Spacer(),

                              Center(
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF32E0C4),
                                    minimumSize: const Size(220, 50),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  onPressed: _saving ? null : _guardarConsulta,
                                  child: _saving
                                      ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : const Text(
                                          'Guardar consulta',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontFamily: 'Outfit',
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputBox({
    required TextEditingController controller,
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEEEEEE),
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1E000000),
            blurRadius: 1,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF666161),
            fontFamily: 'Outfit',
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
