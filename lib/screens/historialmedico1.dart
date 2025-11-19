import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';
import 'package:proyectoui_ux/screens/historialmedico2.dart';

class Historiamedica1 extends StatefulWidget {
  final int userId;

  const Historiamedica1({
    super.key,
    required this.userId,
  });

  @override
  State<Historiamedica1> createState() => _Historiamedica1State();
}

class _Historiamedica1State extends State<Historiamedica1> {
  final SqliteHandeler _dbHandler = SqliteHandeler();
  bool _loading = true;
  List<Map<String, dynamic>> _consultas = [];

  @override
  void initState() {
    super.initState();
    _loadConsultas();
  }

  Future<void> _loadConsultas() async {
    setState(() => _loading = true);
    final db = await _dbHandler.getDb();


    final historial = await db.query(
      'historial',
      where: 'usuario_id = ?',
      whereArgs: [widget.userId],
    );

    if (historial.isEmpty) {

      setState(() {
        _consultas = [];
        _loading = false;
      });
      return;
    }

    final int historialId = historial.first['id'] as int;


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
  }

  @override
  Widget build(BuildContext context) {
    final double vh = MediaQuery.of(context).size.height;
    final double containerH = math.max(vh, 844);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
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
                      decoration: const BoxDecoration(color: Colors.white),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // TÍTULO
                          const Padding(
                            padding: EdgeInsets.fromLTRB(24, 24, 24, 8),
                            child: Text(
                              'Historial médico',
                              style: TextStyle(
                                color: Color(0xFF32E0C4),
                                fontSize: 24,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

         
                          Expanded(
                            child: _loading
                                ? const Center(
                                    child: CircularProgressIndicator(),
                                  )
                                : _consultas.isEmpty
                                    ? const Center(
                                        child: Text(
                                          'Aún no tienes consultas registradas.',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily: 'Outfit',
                                          ),
                                        ),
                                      )
                                    : ListView.builder(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                          vertical: 8,
                                        ),
                                        itemCount: _consultas.length,
                                        itemBuilder: (context, index) {
                                          final c = _consultas[index];
                                          final fecha =
                                              (c['fecha'] ?? '') as String;
                                          final motivo =
                                              (c['motivo'] ?? 'Sin motivo')
                                                  as String;
                                          final fc =
                                              c['frecuencia_cardiaca'] ?? '-';
                                          final tas =
                                              c['tension_sistolica'] ?? '-';
                                          final tad =
                                              c['tension_diastolica'] ?? '-';

                                          return Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            elevation: 2,
                                            margin: const EdgeInsets.symmetric(
                                                vertical: 6),
                                            child: ListTile(
                                              title: Text(
                                                motivo,
                                                style: const TextStyle(
                                                  fontFamily: 'Outfit',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              subtitle: Text(
                                                'Fecha: $fecha\nTA: $tas/$tad   FC: $fc',
                                                style: const TextStyle(
                                                  fontFamily: 'Outfit',
                                                  fontSize: 13,
                                                  height: 1.3,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                          ),

             
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                                16, 0, 16, 24),
                            child: SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF32E0C4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => Historialmedico2(
                                        userId: widget.userId,
                                      ),
                                    ),
                                  );
                              
                                  _loadConsultas();
                                },
                                child: const Text(
                                  'Registrar nueva consulta',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w700,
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
          ),
        ),
      ),
    );
  }
}
