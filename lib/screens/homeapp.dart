import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/crearcuentausuario.dart';
import 'login.dart';
import 'dart:math' as math;

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});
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
                            left: -5,
                            top: 62,
                            child: Container(
                              width: 400,
                              height: 742,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(color: Colors.white),
                              child: Stack(
                                children: [
                                  Positioned(
                                    left: 16,
                                    top: 624,
                                    child: Container(
                                      width: 367.62,
                                      height: 66.56,
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFEEEEEE),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            15.36,
                                          ),
                                        ),
                                        shadows: [
                                          BoxShadow(
                                            color: Color(0x8C000000),
                                            blurRadius: 4.10,
                                            offset: Offset(0, 2.05),
                                            spreadRadius: 0,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 16,
                                    top: 624,
                                    child: Container(
                                      width: 179.20,
                                      height: 66.56,
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFF32E0C4),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(15.36),
                                            bottomLeft: Radius.circular(15.36),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 69.32,
                                    top: 639.36,
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => Login(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'Ingresar',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 22.53,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 233.09,
                                    top: 639.36,
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => Crearcuentaregular(),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        'Registrarme',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: const Color(0xFF666161),
                                          fontSize: 22.53,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 23,
                                    top: 147,
                                    child: Container(
                                      width: 135.17,
                                      height: 3.07,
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
                                    left: 360.17,
                                    top: 150.07,
                                    child: Container(
                                      transform: Matrix4.identity()
                                        ..translate(0.0, 0.0)
                                        ..rotateZ(-3.14),
                                      width: 135.17,
                                      height: 3.07,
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
                                    left: 54,
                                    top: 33,
                                    child: Container(
                                      width: 283,
                                      height: 145,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage('lib/images/1.png'),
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
                            left: 0,
                            top: 285,
                            child: Container(
                              width: 390,
                              height: 357,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage('lib/images/2.png'),
                                  fit: BoxFit.cover,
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
