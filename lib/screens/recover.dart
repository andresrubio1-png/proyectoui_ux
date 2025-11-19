import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/login.dart';
import 'package:proyectoui_ux/screens/recoveremail.dart';

import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Recover extends StatefulWidget {
  const Recover({super.key});

  @override
  State<Recover> createState() => _RecoverState();
}

class _RecoverState extends State<Recover> {
  final TextEditingController _emailController = TextEditingController();
  final SqliteHandeler _dbHandler = SqliteHandeler();

  Future<void> _verificarEmail() async {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa tu correo electrónico'),
        ),
      );
      return;
    }

    try {
      final db = await _dbHandler.getDb();

      // Tabla: usuario | Columna: correo
      final result = await db.query(
        'usuario',
        where: 'correo = ?',
        whereArgs: [email],
      );

      if (result.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => Recoveremail()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No existe una cuenta con ese correo')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al verificar el correo: $e')),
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
                            top: 65,
                            child: Container(
                              width: 390,
                              height: 739,
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                              ),
                              child: Stack(
                                children: [
                                  const Positioned(
                                    left: 31,
                                    top: 31,
                                    child: Text(
                                      'ACS Health',
                                      style: TextStyle(
                                        color: Color(0xFF32E0C4),
                                        fontSize: 60,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 171,
                                    top: 127,
                                    child: Container(
                                      width: 42,
                                      height: 46,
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
                          const Positioned(
                            left: 39,
                            top: 339,
                            child: SizedBox(
                              width: 307,
                              height: 108,
                              child: Text(
                                'Introduzca su cuenta de correo electrónico y nosotros enviaremos un enlace para restablecer su contraseña.\n\n  ',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF666161),
                                  fontSize: 20,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          // Botón Enviar (fondo)
                          Positioned(
                            left: 15,
                            top: 579,
                            child: Container(
                              width: 359,
                              height: 59,
                              decoration: ShapeDecoration(
                                color: const Color(0xFF32E0C4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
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
                          // Campo de correo
                          Positioned(
                            left: 25,
                            top: 483,
                            child: Container(
                              width: 339,
                              height: 59,
                              decoration: ShapeDecoration(
                                color: const Color(0xFFEEEEEE),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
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
                              child: TextField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 18,
                                  ),
                                  hintText: 'Correo electrónico',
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
                          // Volver a inicio
                          Positioned(
                            left: 145,
                            top: 662,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => Login()),
                                );
                              },
                              child: const Text(
                                'Volver a Inicio',
                                style: TextStyle(
                                  color: Color(0xFF32E0C4),
                                  fontSize: 15,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            left: 161,
                            top: 594,
                            child: GestureDetector(
                              onTap: _verificarEmail,
                              child: const Text(
                                'Enviar',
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

                          Positioned(
                            left: 0,
                            top: 10,
                            child: Container(
                              width: 375,
                              height: 44,
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(),
                              child: Stack(
                                children: [
                                  const Positioned(
                                    left: 0,
                                    top: 0,
                                    child: SizedBox(
                                      width: 375,
                                      height: 30,
                                      child: Stack(),
                                    ),
                                  ),
                                  Positioned(
                                    left: 292,
                                    top: 16,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: const [
                                        SizedBox(
                                          width: 20,
                                          height: 14,
                                          child: Stack(),
                                        ),
                                        SizedBox(
                                          width: 16,
                                          height: 14,
                                          child: Stack(),
                                        ),
                                        SizedBox(
                                          width: 25,
                                          height: 14,
                                          child: Stack(
                                            children: [
                                              Positioned(
                                                left: 2,
                                                top: 3,
                                                child: SizedBox(
                                                  width: 19,
                                                  height: 8,
                                                  child: DecoratedBox(
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFF212121),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Positioned(
                                    left: 298,
                                    top: 8,
                                    child: SizedBox(
                                      width: 6,
                                      height: 6,
                                      child: Stack(),
                                    ),
                                  ),
                                  Positioned(
                                    left: 21,
                                    top: 12,
                                    child: Container(
                                      width: 54,
                                      height: 21,
                                      clipBehavior: Clip.antiAlias,
                                      decoration: ShapeDecoration(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      child: const Stack(
                                        children: [
                                          Positioned(
                                            left: 11,
                                            top: 3,
                                            child: SizedBox(
                                              width: 33,
                                              height: 15,
                                              child: Stack(),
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
                          const Positioned(
                            left: 13,
                            top: 278,
                            child: SizedBox(
                              width: 359,
                              height: 41,
                              child: Text(
                                'Recupera tu cuenta',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF212121),
                                  fontSize: 32,
                                  fontFamily: 'Comfortaa',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 21,
                            top: 213,
                            child: Container(
                              width: 132,
                              height: 3,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment(0.96, 0.33),
                                  end: Alignment(0.23, 1.00),
                                  colors: [
                                    Color(0xFF32E0C4),
                                    Color(0x00C4C4C4),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 362,
                            top: 215,
                            child: Container(
                              transform: Matrix4.identity()
                                ..translate(0.0, 0.0)
                                ..rotateZ(-3.14),
                              width: 132,
                              height: 3,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment(0.96, 0.33),
                                  end: Alignment(0.23, 1.00),
                                  colors: [
                                    Color(0xFF32E0C4),
                                    Color(0x00C4C4C4),
                                  ],
                                ),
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
