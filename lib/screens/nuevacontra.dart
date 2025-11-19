import 'package:flutter/material.dart';

class NewPassword extends StatelessWidget {
  const NewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
              colors: [const Color(0xFF32E0C4), const Color(0xFF0D7377)],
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
                        left: 87,
                        top: 39,
                        child: Container(
                          width: 216,
                          height: 136,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(),
                          child: Stack(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 13,
                top: 564,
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
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 22,
                top: 392,
                child: Container(
                  width: 339,
                  height: 59,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFEEEEEE),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    shadows: [
                      BoxShadow(
                        color: Color(0x1E000000),
                        blurRadius: 1,
                        offset: Offset(0, 2),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 22,
                top: 461,
                child: Container(
                  width: 339,
                  height: 59,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFEEEEEE),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    shadows: [
                      BoxShadow(
                        color: Color(0x1E000000),
                        blurRadius: 1,
                        offset: Offset(0, 2),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 43,
                top: 413,
                child: Text(
                  'Contraseña',
                  style: TextStyle(
                    color: const Color(0xFF666161),
                    fontSize: 15,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Positioned(
                left: 43,
                top: 482,
                child: Text(
                  'Confirmar contraseña',
                  style: TextStyle(
                    color: const Color(0xFF666161),
                    fontSize: 15,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Positioned(
                left: 162,
                top: 579,
                child: Text(
                  'Crear',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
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
                        child: SizedBox(width: 375, height: 30, child: Stack()),
                      ),
                      Positioned(
                        left: 292,
                        top: 16,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 4,
                          children: [
                            SizedBox(width: 20, height: 14, child: Stack()),
                            SizedBox(width: 16, height: 14, child: Stack()),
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
                                        color: const Color(0xFF212121),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(1)),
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
                        child: SizedBox(width: 6, height: 6, child: Stack()),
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
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                left: 11,
                                top: 3,
                                child: SizedBox(width: 33, height: 15, child: Stack()),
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
                top: 279,
                child: SizedBox(
                  width: 359,
                  height: 38,
                  child: Text(
                    'Crea tu nueva contraseña',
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
                left: 34,
                top: 317,
                child: SizedBox(
                  width: 307,
                  height: 55,
                  child: Text(
                    'Escribe una nueva contraseña para iniciar sesión.',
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
            ],
          ),
        ),
      ],
    );
  }
}