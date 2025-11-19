import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Historialmedico2 extends StatefulWidget {
  final int userId;

  const Historialmedico2({
    super.key,
    required this.userId,
  });

  @override
  State<Historialmedico2> createState() => _Historialmedico2State();
}

class _Historialmedico2State extends State<Historialmedico2> {
  final SqliteHandeler _dbHandler = SqliteHandeler();

  final _motivoController = TextEditingController();
  final _exploracionController = TextEditingController();
  final _temperaturaController = TextEditingController();
  final _fcController = TextEditingController();
  final _frController = TextEditingController();
  final _satController = TextEditingController();
  final _tasController = TextEditingController();
  final _tadController = TextEditingController();

  bool _saving = false;

  @override
  void dispose() {
    _motivoController.dispose();
    _exploracionController.dispose();
    _temperaturaController.dispose();
    _fcController.dispose();
    _frController.dispose();
    _satController.dispose();
    _tasController.dispose();
    _tadController.dispose();
    super.dispose();
  }

  Future<void> _guardarConsulta() async {
    final motivo = _motivoController.text.trim();
    final exploracion = _exploracionController.text.trim();

    if (motivo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El motivo de consulta es obligatorio'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final db = await _dbHandler.getDb();
      
      final historial = await db.query(
        'historial',
        where: 'usuario_id = ?',
        whereArgs: [widget.userId],
      );

      int historialId;
      if (historial.isEmpty) {
        historialId = await db.insert(
          'historial',
          {'usuario_id': widget.userId},
        );
      } else {
        historialId = historial.first['id'] as int;
      }

      await db.insert('consulta', {
        'historial_id': historialId,
        'doctor_id': null, 
        'motivo': motivo,
        'exploracion': exploracion,
        'temperatura':
            double.tryParse(_temperaturaController.text.trim()),
        'frecuencia_cardiaca':
            int.tryParse(_fcController.text.trim()),
        'frecuencia_respiratoria':
            int.tryParse(_frController.text.trim()),
        'saturacion': double.tryParse(_satController.text.trim()),
        'tension_sistolica': int.tryParse(_tasController.text.trim()),
        'tension_diastolica': int.tryParse(_tadController.text.trim()),
        'fecha': DateTime.now().toIso8601String(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Consulta guardada correctamente'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context); 
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar: $e'),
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
                   
                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 739,
                        decoration:
                            const BoxDecoration(color: Colors.white),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                              24, 24, 24, 16),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Consulta',
                                  style: TextStyle(
                                    color: Color(0xFF333333),
                                    fontSize: 24,
                                    fontFamily: 'Comfortaa',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  '2/2',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: 'Outfit',
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 24),

                                _label('Motivo de consulta*'),
                                _inputArea(_motivoController,
                                    hint: 'Describe el motivo principal'),

                                const SizedBox(height: 12),
                                _label('Exploración / notas'),
                                _inputArea(
                                  _exploracionController,
                                  hint:
                                      'Hallazgos, notas relevantes, etc.',
                                  maxLines: 3,
                                ),

                                const SizedBox(height: 16),
                                _label('Temperatura (°C)'),
                                _inputField(_temperaturaController,
                                    keyboardType:
                                        TextInputType.numberWithOptions(
                                            decimal: true)),

                                const SizedBox(height: 12),
                                _label('Frecuencia cardiaca (lpm)'),
                                _inputField(_fcController,
                                    keyboardType:
                                        TextInputType.number),

                                const SizedBox(height: 12),
                                _label('Frecuencia respiratoria (rpm)'),
                                _inputField(_frController,
                                    keyboardType:
                                        TextInputType.number),

                                const SizedBox(height: 12),
                                _label('Saturación O₂ (%)'),
                                _inputField(_satController,
                                    keyboardType:
                                        TextInputType.numberWithOptions(
                                            decimal: true)),

                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _label('TAS'),
                                          _inputField(_tasController,
                                              keyboardType:
                                                  TextInputType.number),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _label('TAD'),
                                          _inputField(_tadController,
                                              keyboardType:
                                                  TextInputType.number),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFF32E0C4),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(15),
                                      ),
                                    ),
                                    onPressed: _saving
                                        ? null
                                        : _guardarConsulta,
                                    child: _saving
                                        ? const SizedBox(
                                            width: 22,
                                            height: 22,
                                            child:
                                                CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text(
                                            'Guardar',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 22,
                                              fontFamily: 'Outfit',
                                              fontWeight: FontWeight.w700,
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
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF212121),
        fontSize: 15,
        fontFamily: 'Outfit',
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _inputField(
    TextEditingController controller, {
    TextInputType? keyboardType,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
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
        keyboardType: keyboardType,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding:
              EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  Widget _inputArea(
    TextEditingController controller, {
    String? hint,
    int maxLines = 3,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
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
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF666161),
            fontSize: 14,
            fontFamily: 'Outfit',
          ),
        ),
      ),
    );
  }
}
