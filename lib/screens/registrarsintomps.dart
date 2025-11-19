import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Regsintomas extends StatefulWidget {
  final int userId;

  const Regsintomas({
    super.key,
    required this.userId,
  });

  @override
  State<Regsintomas> createState() => _RegsintomasState();
}

class _RegsintomasState extends State<Regsintomas> {
  final _descripcionController = TextEditingController();      // Qué síntomas presentas
  final _intensidadController = TextEditingController();       // Intensidad del malestar
  final _medicamentosController = TextEditingController();     // Estás tomando medicamentos?
  final _contactoController = TextEditingController();         // Contacto con personas enfermas?
  final _empeoramientoController = TextEditingController();    // Han empeorado?

  final SqliteHandeler _dbHandler = SqliteHandeler();
  bool _saving = false;

  @override
  void dispose() {
    _descripcionController.dispose();
    _intensidadController.dispose();
    _medicamentosController.dispose();
    _contactoController.dispose();
    _empeoramientoController.dispose();
    super.dispose();
  }

  Future<void> _guardarSintomas() async {
    if (_descripcionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor escribe qué síntomas presentas'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final db = await _dbHandler.getDb();

      await db.insert('sintomas', {
        'usuario_id': widget.userId,
        'descripcion': _descripcionController.text.trim(),
        'intensidad': _intensidadController.text.trim(),
        'medicamentos': _medicamentosController.text.trim(),
        'contacto_enfermos': _contactoController.text.trim(),
        'empeoramiento': _empeoramientoController.text.trim(),
        'fecha': DateTime.now().toIso8601String(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Síntomas registrados correctamente'),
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
                  gradient: SweepGradient(
                    center: const Alignment(0, -0.37),
                    startAngle: -4.62,
                    endAngle: 1.66,
                    colors: const [Color(0xFF32E0C4), Color(0xFF0D7377)],
                    stops: const [0.14, 0.91],
                    transform: GradientRotation(-4.62),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: Stack(
                  children: [
                    // Fondo blanco redondeado
                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 745,
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: Stack(
                          children: [
                            // Título
                            const Positioned(
                              left: 52,
                              top: 101,
                              child: Text(
                                'Registro de Síntomas',
                                style: TextStyle(
                                  color: Color(0xFF333333),
                                  fontSize: 24,
                                  fontFamily: 'Comfortaa',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),

                            // Tarjeta turquesa
                            Positioned(
                              left: 0,
                              top: 145,
                              child: Container(
                                width: 390,
                                height: 620,
                                decoration: ShapeDecoration(
                                  gradient: const LinearGradient(
                                    begin: Alignment(0.50, -0.37),
                                    end: Alignment(0.50, 1.00),
                                    colors: [Color(0xFF32E0C4), Color(0xFF0D7377)],
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x0C000000),
                                      blurRadius: 20,
                                      offset: Offset(0, 0),
                                    ),
                                  ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 24, vertical: 24),
                                  child: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        _label('Qué síntomas presentas'),
                                        _input(
                                          _descripcionController,
                                          maxLines: 3,
                                          hint: 'Ej: Fiebre, tos, dolor de cabeza...',
                                        ),
                                        const SizedBox(height: 12),

                                        _label('Intensidad del malestar'),
                                        _input(
                                          _intensidadController,
                                          hint: 'Leve / Moderado / Severo',
                                        ),
                                        const SizedBox(height: 12),

                                        _label('¿Estás tomando medicamentos?'),
                                        _input(
                                          _medicamentosController,
                                          hint:
                                              'Ej: Acetaminofén 500mg cada 8 horas',
                                        ),
                                        const SizedBox(height: 12),

                                        _label(
                                            '¿Has tenido contacto con personas enfermas?'),
                                        _input(
                                          _contactoController,
                                          hint: 'Sí / No + detalles',
                                        ),
                                        const SizedBox(height: 12),

                                        _label(
                                            '¿Los síntomas han empeorado en los últimos días?'),
                                        _input(
                                          _empeoramientoController,
                                          hint: 'Describe si han empeorado o mejorado',
                                        ),
                                        const SizedBox(height: 24),

                                        Center(
                                          child: GestureDetector(
                                            onTap:
                                                _saving ? null : _guardarSintomas,
                                            child: Container(
                                              width: 260,
                                              height: 55,
                                              decoration: ShapeDecoration(
                                                color: const Color(0xFF32E0C4),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                              ),
                                              child: Center(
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
                                                        'Registrar síntomas',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 20,
                                                          fontFamily: 'Outfit',
                                                          fontWeight:
                                                              FontWeight.w700,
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

                            // Botón atrás
                            Positioned(
                              left: 18,
                              top: 33,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_back,
                                    size: 20,
                                    color: Color(0xFF32E0C4),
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

  Widget _input(
    TextEditingController controller, {
    String? hint,
    int maxLines = 1,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF666161),
            fontSize: 15,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
