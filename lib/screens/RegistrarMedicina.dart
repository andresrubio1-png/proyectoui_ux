import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Medicinas extends StatefulWidget {
  final int userId;

  const Medicinas({super.key, required this.userId});

  @override
  State<Medicinas> createState() => _MedicinasState();
}

class _MedicinasState extends State<Medicinas> {
  final _nombreController = TextEditingController();
  final _cadaCuantoController = TextEditingController();
  final _dosisController = TextEditingController();

  final SqliteHandeler _dbHandler = SqliteHandeler();

  bool _saving = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _cadaCuantoController.dispose();
    _dosisController.dispose();
    super.dispose();
  }

  Future<void> _guardarMedicamento() async {
    final nombre = _nombreController.text.trim();
    final frecuencia = _cadaCuantoController.text.trim();
    final dosis = _dosisController.text.trim();

    if (nombre.isEmpty || frecuencia.isEmpty || dosis.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa todos los campos'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final db = await _dbHandler.getDb();

      await db.insert('medicamentos', {
        'usuario_id': widget.userId,
        'nombre': nombre,
        'frecuencia': frecuencia,
        'dosis': dosis,
        'fecha_inicio': DateTime.now().toIso8601String(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Medicamento guardado correctamente'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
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
                    Container(
                      width: 390,
                      height: 835,
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        gradient: const SweepGradient(
                          center: Alignment(-0, -0.37),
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
                          // FONDO BLANCO
                          Positioned(
                            left: 0,
                            top: 65,
                            child: Container(
                              width: 390,
                              height: 739,
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            top: 65,
                            child: Container(
                              width: 390,
                              height: 695,
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              ),
                              child: Stack(
                                children: [
                                  // ------------ CUERPO VERDE -------------
                                  Positioned(
                                    left: 0,
                                    top: 223,
                                    child: Container(
                                      width: 390,
                                      height: 516,
                                      clipBehavior: Clip.antiAlias,
                                      decoration: const BoxDecoration(),
                                      child: Stack(
                                        children: [
                                          Positioned(
                                            left: 0,
                                            top: 0,
                                            child: Container(
                                              width: 390,
                                              height: 703,
                                              decoration: ShapeDecoration(
                                                gradient: const LinearGradient(
                                                  begin: Alignment(0.50, -0.37),
                                                  end: Alignment(0.50, 1.00),
                                                  colors: [
                                                    Color(0xFF32E0C4),
                                                    Color(0xFF0D7377),
                                                  ],
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                ),
                                                shadows: const [
                                                  BoxShadow(
                                                    color: Color(0x0C000000),
                                                    blurRadius: 20,
                                                    offset: Offset(0, 0),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                          Positioned(
                                            left: 25,
                                            top: 25,
                                            child: SizedBox(
                                              width: 180,
                                              height: 32,
                                              child: Text(
                                                '¿Qué medicamento es?',
                                                style: TextStyle(
                                                  color: const Color(
                                                    0xFF212121,
                                                  ),
                                                  fontSize: 15,
                                                  fontFamily: 'Outfit',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: 25,
                                            top: 49,
                                            child: Container(
                                              width: 339,
                                              height: 83,
                                              decoration: ShapeDecoration(
                                                color: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8,
                                                    ),
                                                child: TextField(
                                                  controller: _nombreController,
                                                  maxLines: 3,
                                                  decoration: const InputDecoration(
                                                    border: InputBorder.none,
                                                    hintText:
                                                        'Ej: Acetaminofén 500mg',
                                                    hintStyle: TextStyle(
                                                      color: Color(0xFF666161),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          Positioned(
                                            left: 25,
                                            top: 142,
                                            child: SizedBox(
                                              width: 180,
                                              height: 32,
                                              child: Text(
                                                '¿Cada cuánto?',
                                                style: TextStyle(
                                                  color: const Color(
                                                    0xFF212121,
                                                  ),
                                                  fontSize: 15,
                                                  fontFamily: 'Outfit',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: 26.17,
                                            top: 174,
                                            child: Container(
                                              width: 339,
                                              height: 54,
                                              decoration: ShapeDecoration(
                                                color: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                    ),
                                                child: TextField(
                                                  controller:
                                                      _cadaCuantoController,
                                                  decoration:
                                                      const InputDecoration(
                                                        border:
                                                            InputBorder.none,
                                                        hintText:
                                                            'Ej: Cada 8 horas',
                                                        hintStyle: TextStyle(
                                                          color: Color(
                                                            0xFF666161,
                                                          ),
                                                          fontSize: 14,
                                                          fontFamily: 'Outfit',
                                                        ),
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          Positioned(
                                            left: 25,
                                            top: 243,
                                            child: SizedBox(
                                              width: 227,
                                              child: Text(
                                                'Dosis',
                                                style: TextStyle(
                                                  color: const Color(
                                                    0xFF212121,
                                                  ),
                                                  fontSize: 15,
                                                  fontFamily: 'Outfit',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            left: 26.11,
                                            top: 275,
                                            child: Container(
                                              width: 337.89,
                                              height: 54,
                                              decoration: ShapeDecoration(
                                                color: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                    ),
                                                child: TextField(
                                                  controller: _dosisController,
                                                  decoration: const InputDecoration(
                                                    border: InputBorder.none,
                                                    hintText:
                                                        'Ej: 1 tableta, 10 ml, etc.',
                                                    hintStyle: TextStyle(
                                                      color: Color(0xFF666161),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const Positioned(
                                    left: 98,
                                    top: 102,
                                    child: SizedBox(
                                      width: 190,
                                      child: Text(
                                        'Registro de medicamentos',
                                        style: TextStyle(
                                          color: Color(0xFF333333),
                                          fontSize: 24,
                                          fontFamily: 'Comfortaa',
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 26,
                                    top: 605,
                                    child: Container(
                                      width: 337,
                                      height: 55,
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFF32E0C4),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 95,
                                    top: 621,
                                    child: GestureDetector(
                                      onTap: _saving
                                          ? null
                                          : _guardarMedicamento,
                                      child: SizedBox(
                                        width: 232,
                                        height: 51,
                                        child: Center(
                                          child: _saving
                                              ? const CircularProgressIndicator(
                                                  color: Colors.white,
                                                )
                                              : const Text(
                                                  'Registrar medicación',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 22,
                                                    fontFamily: 'Outfit',
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 18,
                                    top: 33,
                                    child: GestureDetector(
                                      onTap: () => Navigator.pop(context),
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: const BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(
                                              'lib/images/flecha.png',
                                            ),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 169,
                                    top: 23,
                                    child: Container(
                                      width: 47,
                                      height: 50,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('lib/images/4.png'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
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
}
