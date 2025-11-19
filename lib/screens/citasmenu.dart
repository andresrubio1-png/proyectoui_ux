import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';
import 'package:proyectoui_ux/screens/crearconsulta.dart';

class Citasmenu extends StatefulWidget {
  final int userId;

  const Citasmenu({
    super.key,
    required this.userId,
  });

  @override
  State<Citasmenu> createState() => _CitasmenuState();
}

class _CitasmenuState extends State<Citasmenu> {
  final SqliteHandeler _dbHandler = SqliteHandeler();
  List<Map<String, Object?>> _consultas = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _cargarConsultas();
  }

  Future<void> _cargarConsultas() async {
    setState(() => _loading = true);
    try {
      final db = await _dbHandler.getDb();

      final hist = await db.query(
        'historial',
        where: 'usuario_id = ?',
        whereArgs: [widget.userId],
      );

      if (hist.isEmpty) {
        setState(() {
          _consultas = [];
          _loading = false;
        });
        return;
      }

      final historialId = hist.first['id'] as int;

      final consultas = await db.query(
        'consulta',
        where: 'historial_id = ?',
        whereArgs: [historialId],
        orderBy: 'fecha DESC',
      );

      setState(() {
        _consultas = consultas;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar citas: $e'),
          backgroundColor: Colors.red,
        ),
      );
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
                    // fondo blanco
                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 739,
                        decoration: const BoxDecoration(color: Colors.white),
                        child: Column(
                          children: [
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.arrow_back),
                                  color: const Color(0xFF32E0C4),
                                ),
                                const Expanded(
                                  child: Text(
                                    'Mis citas',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xFF333333),
                                      fontSize: 24,
                                      fontFamily: 'Comfortaa',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 48),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // botón crear consulta
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 24.0),
                              child: SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF32E0C4),
                                    minimumSize: const Size(0, 48),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => Crearconsulta(
                                          userId: widget.userId,
                                        ),
                                      ),
                                    );
                                    // recargar al volver
                                    _cargarConsultas();
                                  },
                                  child: const Text(
                                    'Crear nueva consulta',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'Outfit',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            Expanded(
                              child: _loading
                                  ? const Center(
                                      child: CircularProgressIndicator(),
                                    )
                                  : _consultas.isEmpty
                                      ? const Center(
                                          child: Text(
                                            'Aún no tienes consultas registradas',
                                            style: TextStyle(
                                              fontFamily: 'Outfit',
                                              fontSize: 16,
                                              color: Color(0xFF666161),
                                            ),
                                          ),
                                        )
                                      : ListView.builder(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          itemCount: _consultas.length,
                                          itemBuilder: (context, index) {
                                            final c = _consultas[index];
                                            final motivo =
                                                (c['motivo'] ?? '') as String;
                                            final fecha =
                                                (c['fecha'] ?? '') as String;
                                            final notas =
                                                (c['exploracion'] ?? '') as String;

                                            return Card(
                                              shape:
                                                  RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              elevation: 3,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(12.0),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      motivo.isEmpty
                                                          ? 'Sin motivo'
                                                          : motivo,
                                                      style: const TextStyle(
                                                        fontFamily: 'Outfit',
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      'Fecha: $fecha',
                                                      style: const TextStyle(
                                                        fontFamily: 'Outfit',
                                                        fontSize: 14,
                                                        color:
                                                            Color(0xFF666161),
                                                      ),
                                                    ),
                                                    if (notas.isNotEmpty)
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                    .only(
                                                                top: 6.0),
                                                        child: Text(
                                                          notas,
                                                          maxLines: 3,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                            fontFamily:
                                                                'Outfit',
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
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
}
