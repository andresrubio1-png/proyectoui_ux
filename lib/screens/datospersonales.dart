import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Datospersonales extends StatefulWidget {
  final int userId;

  const Datospersonales({super.key, required this.userId});

  @override
  State<Datospersonales> createState() => _DatospersonalesState();
}

class _DatospersonalesState extends State<Datospersonales> {
  final _nombreController = TextEditingController();
  final _fechaController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _oficioController = TextEditingController();
  final _direccionController = TextEditingController();

  final _enfermedadesController = TextEditingController();
  final _hospitalizacionesController = TextEditingController();
  final _transfusionesController = TextEditingController();
  final _intervencionesController = TextEditingController();
  final _traumatismosController = TextEditingController();

  String _sexo = 'Hombre';

  final SqliteHandeler _dbHandler = SqliteHandeler();
  bool _saving = false;
  bool _loadingUser = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final db = await _dbHandler.getDb();
      final res = await db.query(
        'usuario',
        where: 'id = ?',
        whereArgs: [widget.userId],
      );

      if (res.isNotEmpty) {
        final u = res.first;
        setState(() {
          _nombreController.text = (u['nombre'] ?? '') as String;
          _telefonoController.text = (u['telefono'] ?? '') as String;
          _oficioController.text = (u['oficio'] ?? '') as String;
          _direccionController.text = (u['direccion'] ?? '') as String;
          _fechaController.text = (u['fecha_nacimiento'] ?? '') as String;
          final sexo = u['sexo'] as String?;
          if (sexo != null && sexo.isNotEmpty) {
            _sexo = sexo;
          }
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error cargando datos: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _loadingUser = false);
    }
  }

  Future<void> _guardarDatos() async {
    if (_nombreController.text.trim().isEmpty ||
        _telefonoController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nombre y teléfono son obligatorios'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final db = await _dbHandler.getDb();

      await db.update(
        'usuario',
        {
          'nombre': _nombreController.text.trim(),
          'telefono': _telefonoController.text.trim(),
          'oficio': _oficioController.text.trim(),
          'direccion': _direccionController.text.trim(),
          'fecha_nacimiento': _fechaController.text.trim(),
          'sexo': _sexo,
        },
        where: 'id = ?',
        whereArgs: [widget.userId],
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Datos guardados correctamente'),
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
  void dispose() {
    _nombreController.dispose();
    _fechaController.dispose();
    _telefonoController.dispose();
    _oficioController.dispose();
    _direccionController.dispose();
    _enfermedadesController.dispose();
    _hospitalizacionesController.dispose();
    _transfusionesController.dispose();
    _intervencionesController.dispose();
    _traumatismosController.dispose();
    super.dispose();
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
            height: containerH,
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
                  // Fondo blanco principal
                  Positioned(
                    left: 0,
                    top: 65,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                    ),
                  ),

                  const Positioned(
                    left: 87,
                    top: 103,
                    child: Text(
                      'Datos personales',
                      style: TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 24,
                        fontFamily: 'Comfortaa',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  // Fecha arriba
                  Positioned(
                    left: 78,
                    top: 177,
                    child: SizedBox(
                      width: 127,
                      height: 62,
                      child: Column(
                        children: [
                          const SizedBox(height: 24),
                          Container(
                            height: 37,
                            decoration: ShapeDecoration(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                _fechaController.text.isEmpty
                                    ? 'Fecha: --/--/----'
                                    : 'Fecha: ${_fechaController.text}',
                                style: const TextStyle(
                                  color: Color(0xFF666161),
                                  fontSize: 12,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned.fill(
                    top: 155,
                    bottom: 0,
                    child: Container(
                      decoration: ShapeDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment(0.50, -0.37),
                          end: Alignment(0.50, 1.00),
                          colors: [Color(0xFF32E0C4), Color(0xFF0D7377)],
                        ),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                        shadows: const [
                          BoxShadow(
                            color: Color(0x0C000000),
                            blurRadius: 20,
                            offset: Offset(0, 0),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: _loadingUser
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(
                                24,
                                80,
                                24,
                                120,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('Nombre*'),
                                  _buildInput(
                                    _nombreController,
                                    hint: 'Nombre completo',
                                  ),
                                  const SizedBox(height: 16),

                                  _buildLabel('Fecha de nacimiento *'),
                                  _buildInput(
                                    _fechaController,
                                    hint: 'DD/MM/AAAA',
                                    keyboardType: TextInputType.datetime,
                                  ),
                                  const SizedBox(height: 16),

                                  _buildLabel('Sexo*'),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      _buildSexoOption('Hombre'),
                                      const SizedBox(width: 16),
                                      _buildSexoOption('Mujer'),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  _buildLabel('Teléfono*'),
                                  _buildInput(
                                    _telefonoController,
                                    hint: 'Número de contacto',
                                    keyboardType: TextInputType.phone,
                                  ),
                                  const SizedBox(height: 16),

                                  _buildLabel('Oficio*'),
                                  _buildInput(
                                    _oficioController,
                                    hint: 'Profesión u ocupación',
                                  ),
                                  const SizedBox(height: 16),

                                  _buildLabel('Dirección*'),
                                  _buildInput(
                                    _direccionController,
                                    hint: 'Dirección de residencia',
                                  ),
                                  const SizedBox(height: 24),

                                  _buildLabel('Enfermedades'),
                                  _buildInput(
                                    _enfermedadesController,
                                    hint: 'Ninguna / Detalla si aplica',
                                    maxLines: 2,
                                  ),
                                  const SizedBox(height: 16),

                                  // Hospitalizaciones
                                  _buildLabel('Hospitalizaciones'),
                                  _buildInput(
                                    _hospitalizacionesController,
                                    hint: 'Describe hospitalizaciones previas',
                                    maxLines: 2,
                                  ),
                                  const SizedBox(height: 16),

                                  // Transfusiones
                                  _buildLabel('Transfusiones'),
                                  _buildInput(
                                    _transfusionesController,
                                    hint: 'Transfusiones de sangre (si aplica)',
                                    maxLines: 2,
                                  ),
                                  const SizedBox(height: 16),

                                  // Intervenciones
                                  _buildLabel('Intervenciones quirúrgicas'),
                                  _buildInput(
                                    _intervencionesController,
                                    hint: 'Cirugías previas',
                                    maxLines: 2,
                                  ),
                                  const SizedBox(height: 16),

                                  // Traumatismos
                                  _buildLabel('Traumatismos / Fracturas'),
                                  _buildInput(
                                    _traumatismosController,
                                    hint:
                                        'Accidentes, fracturas u otros traumatismos',
                                    maxLines: 2,
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),

                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 40,
                    child: Center(
                      child: GestureDetector(
                        onTap: _saving ? null : _guardarDatos,
                        child: Container(
                          width: 180,
                          height: 50,
                          decoration: ShapeDecoration(
                            color: const Color(0xFF32E0C4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x8C000000),
                                blurRadius: 4,
                                offset: Offset(0, 5),
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Center(
                            child: _saving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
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

  Widget _buildLabel(String text) {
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

  Widget _buildInput(
    TextEditingController controller, {
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 4),
      decoration: BoxDecoration(
        color: Colors.white,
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
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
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

  Widget _buildSexoOption(String value) {
    final bool selected = _sexo == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _sexo = value;
        });
      },
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: const ShapeDecoration(
              color: Colors.white,
              shape: OvalBorder(),
            ),
            child: Center(
              child: Container(
                width: 14,
                height: 14,
                decoration: ShapeDecoration(
                  color: selected ? const Color(0xFF32E0C4) : Colors.white,
                  shape: const OvalBorder(),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
