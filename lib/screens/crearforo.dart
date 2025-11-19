import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';
import 'package:proyectoui_ux/screens/foros.dart';

class Crearforo extends StatefulWidget {
  final int userId; 

  const Crearforo({
    super.key,
    required this.userId,
  });

  @override
  State<Crearforo> createState() => _CrearforoState();
}

class _CrearforoState extends State<Crearforo> {
  final _temaController = TextEditingController();
  final _contenidoController = TextEditingController();
  final SqliteHandeler _dbHandler = SqliteHandeler();
  bool _saving = false;

  @override
  void dispose() {
    _temaController.dispose();
    _contenidoController.dispose();
    super.dispose();
  }

  Future<void> _crearForo() async {
    final tema = _temaController.text.trim();
    final contenido = _contenidoController.text.trim();

    if (tema.isEmpty || contenido.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa el tema y el contenido'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final db = await _dbHandler.getDb();

      await db.insert('foros', {
        'usuario_id': widget.userId,
        'tema': tema,
        'contenido': contenido,
        'fecha': DateTime.now().toIso8601String(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Foro creado correctamente'),
          backgroundColor: Colors.green,
        ),
      );

      // Puedes volver a la lista de foros
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) =>  Foros(userId: widget.userId)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al crear el foro: $e'),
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
                    Container(
                      width: 390,
                      height: 844,
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        gradient: SweepGradient(
                          center: const Alignment(-0, -0.37),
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
                          // Fondo blanco principal
                          Positioned(
                            left: 0,
                            top: 65,
                            child: Container(
                              width: 390,
                              height: 739,
                              decoration:
                                  const BoxDecoration(color: Colors.white),
                              child: Stack(
                                children: [
                                  // Flecha atrás
                                  Positioned(
                                    left: 29,
                                    top: 21,
                                    child: GestureDetector(
                                      onTap: () => Navigator.pop(context),
                                      child: Container(
                                        width: 40,
                                        height: 40,
                                        decoration: const BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(
                                                'lib/images/flecha.png'),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Logo
                                  Positioned(
                                    left: 332,
                                    top: 10,
                                    child: Container(
                                      width: 58,
                                      height: 62,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('lib/images/4.png'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Campo Tema
                                  Positioned(
                                    left: 28.5,
                                    top: 90,
                                    child: Container(
                                      width: 339,
                                      height: 59,
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFEEEEEE),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        shadows: const [
                                          BoxShadow(
                                            color: Color(0x8C000000),
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                            spreadRadius: 0,
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16),
                                        child: TextField(
                                          controller: _temaController,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            hintText: 'Tema del foro',
                                            hintStyle: TextStyle(
                                              color: Color(0xFF666161),
                                              fontSize: 15,
                                              fontFamily: 'Outfit',
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Campo Contenido (multilínea)
                                  Positioned(
                                    left: 28.5,
                                    top: 170,
                                    child: Container(
                                      width: 339,
                                      height: 380,
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFEEEEEE),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        shadows: const [
                                          BoxShadow(
                                            color: Color(0x8C000000),
                                            blurRadius: 4,
                                            offset: Offset(0, 2),
                                            spreadRadius: 0,
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 12,
                                        ),
                                        child: TextField(
                                          controller: _contenidoController,
                                          maxLines: null,
                                          keyboardType:
                                              TextInputType.multiline,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            hintText:
                                                'Escribe aquí la descripción / contenido del foro...',
                                            hintStyle: TextStyle(
                                              color: Color(0xFF666161),
                                              fontSize: 15,
                                              fontFamily: 'Outfit',
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Botón "Crear foro"
                                  Positioned(
                                    left: 16,
                                    top: 655,
                                    child: GestureDetector(
                                      onTap: _saving ? null : _crearForo,
                                      child: Container(
                                        width: 359,
                                        height: 59,
                                        decoration: ShapeDecoration(
                                          color: const Color(0xFF32E0C4),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          shadows: const [
                                            BoxShadow(
                                              color: Color(0x8C000000),
                                              blurRadius: 4,
                                              offset: Offset(0, 2),
                                              spreadRadius: 0,
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: _saving
                                              ? const CircularProgressIndicator(
                                                  color: Colors.white,
                                                )
                                              : const Text(
                                                  'Crear foro',
                                                  textAlign: TextAlign.center,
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
