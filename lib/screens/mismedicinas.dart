import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/RegistrarMedicina.dart';

import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Mismedicinas extends StatefulWidget {
  final int userId;

  const Mismedicinas({super.key, required this.userId});

  @override
  State<Mismedicinas> createState() => _MismedicinasState();
}

class _MismedicinasState extends State<Mismedicinas> {
  final SqliteHandeler _dbHandler = SqliteHandeler();

  bool _loading = true;
  List<Map<String, dynamic>> _medicamentos = [];

  @override
  void initState() {
    super.initState();
    _cargarMedicamentos();
  }

  Future<void> _cargarMedicamentos() async {
    setState(() => _loading = true);
    try {
      final db = await _dbHandler.getDb();

      final result = await db.query(
        'medicamentos',
        where: 'usuario_id = ?',
        whereArgs: [widget.userId],
        orderBy: 'id DESC',
      );

      setState(() {
        _medicamentos = result;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar medicamentos: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
    setState(() => _loading = false);
  }

  Future<void> _irARegistrarMedicacion() async {
    final creado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => Medicinas(userId: widget.userId)),
    );

    if (creado == true) {
      _cargarMedicamentos();
    }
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
                      height: 844,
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
                          Positioned(
                            left: 0,
                            top: 52,
                            child: Container(
                              width: 390,
                              height: 739,
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                              ),
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 16,
                                    top: 14,
                                    child: GestureDetector(
                                      onTap: () => Navigator.pop(context),
                                      child: Container(
                                        width: 86,
                                        height: 86,
                                        decoration: ShapeDecoration(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              50,
                                            ),
                                          ),
                                        ),
                                        child: Stack(
                                          children: [
                                            Positioned(
                                              left: 30.71,
                                              top: 23,
                                              child: Container(
                                                width: 64.50,
                                                height: 50.68,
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
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 313,
                                    top: 20,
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

                                  const Positioned(
                                    left: 32,
                                    top: 108,
                                    child: SizedBox(
                                      width: 216,
                                      height: 34,
                                      child: Text(
                                        'Mis medicinas:',
                                        style: TextStyle(
                                          color: Color(0xFF32E0C4),
                                          fontSize: 24,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Positioned(
                                    left: 20,
                                    right: 20,
                                    top: 160,
                                    bottom: 120,
                                    child: _loading
                                        ? const Center(
                                            child: CircularProgressIndicator(),
                                          )
                                        : _medicamentos.isEmpty
                                        ? const Center(
                                            child: Text(
                                              'No tienes medicamentos registrados.',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: Color(0xFF666161),
                                                fontSize: 16,
                                                fontFamily: 'Outfit',
                                              ),
                                            ),
                                          )
                                        : ListView.builder(
                                            itemCount: _medicamentos.length,
                                            itemBuilder: (context, index) {
                                              final med = _medicamentos[index];
                                              final nombre =
                                                  med['nombre'] ?? '';
                                              final frecuencia =
                                                  med['frecuencia'] ?? '';
                                              final dosis = med['dosis'] ?? '';
                                              final fechaRaw =
                                                  med['fecha_inicio']
                                                      as String?;
                                              DateTime? fecha;
                                              if (fechaRaw != null) {
                                                try {
                                                  fecha = DateTime.parse(
                                                    fechaRaw,
                                                  );
                                                } catch (_) {}
                                              }

                                              final fechaTexto = fecha != null
                                                  ? '${fecha.day.toString().padLeft(2, '0')}/${fecha.month.toString().padLeft(2, '0')}/${fecha.year}'
                                                  : '';

                                              return Container(
                                                margin: const EdgeInsets.only(
                                                  bottom: 12,
                                                ),
                                                padding: const EdgeInsets.all(
                                                  12,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    0xFFF5F5F5,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Color(0x11000000),
                                                      blurRadius: 3,
                                                      offset: Offset(0, 1),
                                                    ),
                                                  ],
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      nombre,
                                                      style: const TextStyle(
                                                        color: Color(
                                                          0xFF212121,
                                                        ),
                                                        fontSize: 16,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      'Frecuencia: $frecuencia',
                                                      style: const TextStyle(
                                                        color: Color(
                                                          0xFF444444,
                                                        ),
                                                        fontSize: 14,
                                                        fontFamily: 'Outfit',
                                                      ),
                                                    ),
                                                    Text(
                                                      'Dosis: $dosis',
                                                      style: const TextStyle(
                                                        color: Color(
                                                          0xFF444444,
                                                        ),
                                                        fontSize: 14,
                                                        fontFamily: 'Outfit',
                                                      ),
                                                    ),
                                                    if (fechaTexto.isNotEmpty)
                                                      Text(
                                                        'Desde: $fechaTexto',
                                                        style: const TextStyle(
                                                          color: Color(
                                                            0xFF777777,
                                                          ),
                                                          fontSize: 12,
                                                          fontFamily: 'Outfit',
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              );
                                            },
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
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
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
                                    left: 99,
                                    top: 640,
                                    child: GestureDetector(
                                      onTap: _irARegistrarMedicacion,
                                      child: const Text(
                                        'Registrar medicina',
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
