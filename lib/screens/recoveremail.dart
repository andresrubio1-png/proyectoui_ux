import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/login.dart';

class Recoveremail extends StatelessWidget {
  const Recoveremail({super.key});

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
                          center: Alignment(-0, -0.37),
                          startAngle: -4.62,
                          endAngle: 1.66,
                          colors: [
                            const Color(0xFF32E0C4),
                            const Color(0xFF0D7377),
                          ],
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
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(color: Colors.white),
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 140,
                                    top: 380,
                                    child: Container(
                                      width: 109,
                                      height: 96,
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('lib/images/5.png'),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: Stack(),
                                    ),
                                  ),
                                  Positioned(
                                    left: 31,
                                    top: 31,
                                    child: Text(
                                      'ACS Health',
                                      style: TextStyle(
                                        color: const Color(0xFF32E0C4),
                                        fontSize: 60,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 157,
                                    top: 121,
                                    child: Container(
                                      width: 62,
                                      height: 67,
                                      decoration: BoxDecoration(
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
                          Positioned(
                            left: 39,
                            top: 318,
                            child: SizedBox(
                              width: 307,
                              height: 108,
                              child: Text(
                                'Esta acción requiere una verificación de correo. Por favor revisa tu buzón de correo y sigue las instrucciones enviadas. ',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: const Color(0xFF666161),
                                  fontSize: 20,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 15,
                            top: 566,
                            child: Container(
                              width: 359,
                              height: 59,
                              decoration: ShapeDecoration(
                                color: const Color(0xFF32E0C4),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                shadows: [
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
                            left: 63,
                            top: 649,
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'No has recibído el mensaje?',
                                    style: TextStyle(
                                      color: const Color(0xFF212121),
                                      fontSize: 15,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '  Reenviar',
                                    style: TextStyle(
                                      color: const Color(0xFF32E0C4),
                                      fontSize: 15,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            left: 151,
                            top: 581,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => Login()),
                                );
                              },
                              child: Text(
                                'Ingresar',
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
                              decoration: BoxDecoration(),
                              child: Stack(
                                children: [
                                  Positioned(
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
                                      spacing: 4,
                                      children: [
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
                                                child: Container(
                                                  width: 19,
                                                  height: 8,
                                                  decoration: ShapeDecoration(
                                                    color: const Color(
                                                      0xFF212121,
                                                    ),
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            1,
                                                          ),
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
                                  Positioned(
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
                                      child: Stack(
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
                          Positioned(
                            left: 13,
                            top: 278,
                            child: SizedBox(
                              width: 359,
                              height: 38,
                              child: Text(
                                '¡Listo! Revisa tu correo.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: const Color(0xFF212121),
                                  fontSize: 24,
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
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment(0.96, 0.33),
                                  end: Alignment(0.23, 1.00),
                                  colors: [
                                    const Color(0xFF32E0C4),
                                    const Color(0x00C4C4C4),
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
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment(0.96, 0.33),
                                  end: Alignment(0.23, 1.00),
                                  colors: [
                                    const Color(0xFF32E0C4),
                                    const Color(0x00C4C4C4),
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
