import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';
import 'package:proyectoui_ux/screens/crearforo.dart';
import 'package:proyectoui_ux/screens/welcome.dart';

class Foros extends StatefulWidget {
  final int userId;
  const Foros({
    super.key,
    required this.userId,
  });

  @override
  State<Foros> createState() => _ForosState();
}

class _ForosState extends State<Foros> {
  final SqliteHandeler _dbHandler = SqliteHandeler();
  late Future<List<Map<String, dynamic>>> _futureForos;

  @override
  void initState() {
    super.initState();
    _futureForos = _cargarForos();
  }

  Future<List<Map<String, dynamic>>> _cargarForos() async {
    final db = await _dbHandler.getDb();
    // Traemos todos los foros, de cualquier usuario, ordenados por fecha DESC
    final result = await db.query(
      'foros',
      orderBy: 'fecha DESC',
    );
    return result;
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
                          // Barra superior simulada
                          Positioned(
                            left: 0,
                            top: 10,
                            child: SizedBox(
                              width: 375,
                              height: 44,
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 21,
                                    top: 12,
                                    child: Container(
                                      width: 54,
                                      height: 21,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // CONTENEDOR BLANCO PRINCIPAL
                          Positioned(
                            left: 0,
                            top: 65,
                            child: Container(
                              width: 390,
                              height: 739,
                              clipBehavior: Clip.antiAlias,
                              decoration:
                                  const BoxDecoration(color: Colors.white),
                              child: Stack(
                                children: [
                                  // Flecha atrás
                                  Positioned(
                                    left: 29,
                                    top: 21,
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => Bienvenido(
                                              userId: widget.userId,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Container(
                                        width: 35,
                                        height: 35,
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

                                  // Pestañas "Foros recientes / Mis foros"
                                  Positioned(
                                    left: 63,
                                    top: 25,
                                    child: Container(
                                      width: 263,
                                      height: 40,
                                      color: const Color(0xFFFEF7FF),
                                      child: Column(
                                        children: [
                                          Expanded(
                                            child: Row(
                                              children: [
                                                // Foros recientes
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: [
                                                      const Text(
                                                        'Foros Recientes',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF32E0C4),
                                                          fontSize: 14,
                                                          fontFamily: 'Roboto',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 1.43,
                                                          letterSpacing: 0.10,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Container(
                                                        width: 100,
                                                        height: 3,
                                                        decoration:
                                                            const ShapeDecoration(
                                                          gradient:
                                                              LinearGradient(
                                                            begin: Alignment(
                                                                0.50, -0.37),
                                                            end: Alignment(
                                                                0.50, 1.00),
                                                            colors: [
                                                              Color(0xFF32E0C4),
                                                              Color(0xFF0D7377),
                                                            ],
                                                          ),
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(
                                                                      100),
                                                              topRight:
                                                                  Radius
                                                                      .circular(
                                                                          100),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                                // Mis foros (solo texto decorativo)
                                                Expanded(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.end,
                                                    children: const [
                                                      Text(
                                                        'Mis foros',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF49454F),
                                                          fontSize: 14,
                                                          fontFamily: 'Roboto',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 1.43,
                                                          letterSpacing: 0.10,
                                                        ),
                                                      ),
                                                      SizedBox(height: 7),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          // Línea separadora abajo
                                          Container(
                                            width: double.infinity,
                                            height: 1,
                                            color: const Color(0xFFCAC4D0),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // --------- LISTA DE FOROS DESDE LA BD ---------
                                  Positioned(
                                    left: 17,
                                    right: 17,
                                    top: 90,
                                    bottom: 120,
                                    child: FutureBuilder<
                                        List<Map<String, dynamic>>>(
                                      future: _futureForos,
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
                                              'Error al cargar los foros: ${snapshot.error}',
                                              style: const TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          );
                                        }

                                        final foros = snapshot.data ?? [];

                                        if (foros.isEmpty) {
                                          return const Center(
                                            child: Text(
                                              'No hay foros creados aún.',
                                              style: TextStyle(
                                                color: Color(0xFF666161),
                                                fontSize: 16,
                                                fontFamily: 'Outfit',
                                              ),
                                            ),
                                          );
                                        }

                                        // Lista de tarjetas
                                        return ListView.separated(
                                          padding:
                                              const EdgeInsets.only(top: 10),
                                          itemCount: foros.length,
                                          separatorBuilder:
                                              (context, index) =>
                                                  const SizedBox(height: 10),
                                          itemBuilder: (context, index) {
                                            final foro = foros[index];
                                            final tema =
                                                foro['tema'] as String? ?? '';
                                            final contenido =
                                                foro['contenido'] as String? ??
                                                    '';
                                            final fechaStr =
                                                foro['fecha'] as String?;
                                            String fechaCorta = '';
                                            if (fechaStr != null &&
                                                fechaStr.length >= 10) {
                                              fechaCorta =
                                                  fechaStr.substring(0, 10);
                                            }

                                            return Container(
                                              decoration: ShapeDecoration(
                                                color:
                                                    const Color(0xFFEEEEEE),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                                shadows: const [
                                                  BoxShadow(
                                                    color: Color(0x1E000000),
                                                    blurRadius: 1,
                                                    offset: Offset(0, 2),
                                                    spreadRadius: 0,
                                                  ),
                                                ],
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 16,
                                                vertical: 10,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    tema.isEmpty
                                                        ? 'Foro #${index + 1}'
                                                        : tema,
                                                    style: const TextStyle(
                                                      color:
                                                          Color(0xFF212121),
                                                      fontSize: 16,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Text(
                                                    contenido,
                                                    maxLines: 3,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      color:
                                                          Color(0xFF666161),
                                                      fontSize: 14,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  if (fechaCorta.isNotEmpty)
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 6),
                                                      child: Text(
                                                        'Fecha: $fechaCorta',
                                                        style: const TextStyle(
                                                          color: Color(
                                                              0xFF999999),
                                                          fontSize: 12,
                                                          fontFamily: 'Outfit',
                                                        ),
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

                                  // --------- BOTÓN CREAR FORO ---------
                                  Positioned(
                                    left: 16,
                                    top: 655,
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
                                    ),
                                  ),
                                  Positioned(
                                    left: 142,
                                    top: 670,
                                    child: GestureDetector(
                                      onTap: () async {
                                        // Ir a crear foro y, al volver, recargar la lista
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => Crearforo(
                                              userId: widget.userId,
                                            ),
                                          ),
                                        );
                                        setState(() {
                                          _futureForos = _cargarForos();
                                        });
                                      },
                                      child: const Text(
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
