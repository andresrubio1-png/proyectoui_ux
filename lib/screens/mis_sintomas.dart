import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';
import 'package:proyectoui_ux/screens/registrarsintomps.dart';

class Mysintomas extends StatefulWidget {
  final int userId;

  const Mysintomas({
    super.key,
    required this.userId,
  });

  @override
  State<Mysintomas> createState() => _MysintomasState();
}

class _MysintomasState extends State<Mysintomas> {
  late Future<List<Map<String, dynamic>>> _futureSintomas;

  @override
  void initState() {
    super.initState();
    _futureSintomas = _getSintomas();
  }

  Future<List<Map<String, dynamic>>> _getSintomas() async {
    final db = await SqliteHandeler().getDb();
    return db.query(
      'sintomas',
      where: 'usuario_id = ?',
      whereArgs: [widget.userId],
      orderBy: 'fecha DESC',
      limit: 5,
    );
  }

  Future<void> _abrirRegistrarSintomas() async {
    // vamos a la pantalla de registro
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Regsintomas(userId: widget.userId),
      ),
    );
    // al volver, recargamos la lista
    setState(() {
      _futureSintomas = _getSintomas();
    });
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
                          Positioned(
                            left: 0,
                            top: 52,
                            child: Container(
                              width: 390,
                              height: 739,
                              clipBehavior: Clip.antiAlias,
                              decoration:
                                  const BoxDecoration(color: Colors.white),
                              child: Stack(
                                children: [
                                  // Botón atrás
                                  Positioned(
                                    left: 16,
                                    top: 14,
                                    child: SizedBox(
                                      width: 86,
                                      height: 86,
                                      child: GestureDetector(
                                        onTap: () => Navigator.pop(context),
                                        child: Container(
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
                                  ),

                                  // Logo
                                  Positioned(
                                    left: 293,
                                    top: 28,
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

                                  // Título
                                  const Positioned(
                                    left: 32,
                                    top: 108,
                                    child: SizedBox(
                                      width: 216,
                                      height: 34,
                                      child: Text(
                                        'Mis Síntomas',
                                        style: TextStyle(
                                          color: Color(0xFF32E0C4),
                                          fontSize: 24,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Recuadro con síntomas recientes
                                  Positioned(
                                    left: 22,
                                    top: 160,
                                    child: Container(
                                      width: 346,
                                      height: 230,
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFF6F6F6),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        shadows: const [
                                          BoxShadow(
                                            color: Color(0x14000000),
                                            blurRadius: 6,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'Síntomas recientes',
                                              style: TextStyle(
                                                color: Color(0xFF212121),
                                                fontSize: 16,
                                                fontFamily: 'Outfit',
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Expanded(
                                              child: FutureBuilder<
                                                  List<Map<String, dynamic>>>(
                                                future: _futureSintomas,
                                                builder: (context, snapshot) {
                                                  if (snapshot.connectionState ==
                                                      ConnectionState.waiting) {
                                                    return const Center(
                                                      child:
                                                          CircularProgressIndicator(),
                                                    );
                                                  }

                                                  if (snapshot.hasError) {
                                                    return Center(
                                                      child: Text(
                                                        'Error al cargar: ${snapshot.error}',
                                                        style: const TextStyle(
                                                          color: Colors.red,
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    );
                                                  }

                                                  final data =
                                                      snapshot.data ?? [];

                                                  if (data.isEmpty) {
                                                    return const Center(
                                                      child: Text(
                                                        'Aún no has registrado síntomas.',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF666161),
                                                          fontSize: 14,
                                                          fontFamily: 'Outfit',
                                                        ),
                                                      ),
                                                    );
                                                  }

                                                  return ListView.builder(
                                                    itemCount: data.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final s = data[index];
                                                      final descripcion =
                                                          s['descripcion']
                                                                  ?.toString() ??
                                                              '';
                                                      final intensidad =
                                                          s['intensidad']
                                                                  ?.toString() ??
                                                              '';
                                                      final fechaStr =
                                                          s['fecha']
                                                                  ?.toString() ??
                                                              '';

                                                      String fechaCorta =
                                                          fechaStr;
                                                      if (fechaStr.length >=
                                                          10) {
                                                        fechaCorta =
                                                            fechaStr.substring(
                                                                0, 10);
                                                      }

                                                      return Container(
                                                        margin:
                                                            const EdgeInsets
                                                                .only(
                                                                bottom: 8),
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.white,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(12),
                                                        ),
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  fechaCorta,
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Color(
                                                                        0xFF666161),
                                                                    fontSize:
                                                                        12,
                                                                    fontFamily:
                                                                        'Outfit',
                                                                  ),
                                                                ),
                                                                Text(
                                                                  intensidad,
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Color(
                                                                        0xFF32E0C4),
                                                                    fontSize:
                                                                        12,
                                                                    fontFamily:
                                                                        'Outfit',
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const SizedBox(
                                                                height: 4),
                                                            Text(
                                                              descripcion,
                                                              style:
                                                                  const TextStyle(
                                                                color: Color(
                                                                    0xFF212121),
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Outfit',
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                
                                  Positioned(
                                    left: 29,
                                    top: 624,
                                    child: Container(
                                      width: 339,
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
                                    ),
                                  ),
                                  Positioned(
                                    left: 98,
                                    top: 640,
                                    child: GestureDetector(
                                      onTap: _abrirRegistrarSintomas,
                                      child: const Text(
                                        'Registrar Síntomas',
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
