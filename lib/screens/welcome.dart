import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/citasmenu.dart';
import 'package:proyectoui_ux/screens/foros.dart';
import 'package:proyectoui_ux/screens/mapa.dart';
import 'nav.dart';

class Bienvenido extends StatefulWidget {
  final int userId;          
  const Bienvenido({
    super.key,
    required this.userId,   
  });

  @override
  State<Bienvenido> createState() => _BienvenidoState();
}

class _BienvenidoState extends State<Bienvenido> {
  bool _isNavOpen = false;

  @override
  Widget build(BuildContext context) {
    final double vh = MediaQuery.of(context).size.height;
    final double containerH = vh < 844 ? 844 : vh;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 390,
              height: containerH,
              child: Container(
                width: 390,
                height: containerH,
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
                    // CONTENIDO PRINCIPAL
                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 736,
                        clipBehavior: Clip.antiAlias,
                        decoration: const BoxDecoration(color: Colors.white),
                        child: Stack(
                          children: [
                            // BOTÓN MENÚ
                            Positioned(
                              left: 13,
                              top: 8,
                              child: Container(
                                width: 56,
                                height: 56,
                                clipBehavior: Clip.antiAlias,
                                decoration: ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    Positioned(
                                      left: 10,
                                      top: 28,
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() => _isNavOpen = true);
                                        },
                                        child: Container(
                                          width: 39,
                                          height: 23,
                                          decoration: const BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage('lib/images/7.png'),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // TÍTULO
                            const Positioned(
                              left: 90,
                              top: 31,
                              child: Text(
                                '¡Bienvenido! ',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF212121),
                                  fontSize: 30,
                                  fontFamily: 'Comfortaa',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),

                            // LOGO
                            Positioned(
                              left: 315,
                              top: 26,
                              child: Container(
                                width: 43,
                                height: 46,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('lib/images/4.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),

                            // TARJETAS
                            Positioned(
                              left: 22,
                              top: 333,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => Citasmenu(userId: widget.userId),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 96,
                                  height: 132,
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
                            ),
                            Positioned(
                              left: 147,
                              top: 333,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => Foros(userId: widget.userId),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 96,
                                  height: 132,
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
                            ),
                            Positioned(
                              left: 272,
                              top: 333,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => Mapa(),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 96,
                                  height: 132,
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
                            ),

                            const Positioned(
                              left: 15,
                              top: 291,
                              child: SizedBox(
                                width: 216,
                                height: 34,
                                child: Text(
                                  'Departamentos',
                                  style: TextStyle(
                                    color: Color(0xFF32E0C4),
                                    fontSize: 24,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            const Positioned(
                              left: 39,
                              top: 414,
                              child: SizedBox(
                                width: 61,
                                height: 32,
                                child: Text(
                                  'Citas',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            const Positioned(
                              left: 164,
                              top: 414,
                              child: SizedBox(
                                width: 61,
                                height: 32,
                                child: Text(
                                  'Foros',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            const Positioned(
                              left: 289,
                              top: 414,
                              child: SizedBox(
                                width: 71,
                                height: 32,
                                child: Text(
                                  'Mapa',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 155,
                              top: 343,
                              child: Container(
                                width: 80,
                                height: 69,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('lib/images/9.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 42,
                              top: 343,
                              child: Container(
                                width: 56,
                                height: 63,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage('lib/images/8.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 95,
                              top: 86,
                              child: Container(
                                width: 181,
                                height: 169,
                                decoration: ShapeDecoration(
                                  image: const DecorationImage(
                                    image: AssetImage('lib/images/6.png'),
                                    fit: BoxFit.cover,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(62),
                                  ),
                                ),
                              ),
                            ),
                            const Positioned(
                              left: 15,
                              top: 514,
                              child: SizedBox(
                                width: 216,
                                height: 34,
                                child: Text(
                                  'Recordatorios',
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
                              left: 15,
                              top: 550,
                              child: Container(
                                width: 360,
                                height: 120,
                                decoration: ShapeDecoration(
                                  color: const Color(0xFF32E0C4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x55000000),
                                      blurRadius: 6,
                                      offset: Offset(0, 3),
                                      spreadRadius: 0,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Container(
                                    width: 320,
                                    height: 70,
                                    decoration: ShapeDecoration(
                                      color: const Color(0xFFEFEFEF),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      shadows: const [
                                        BoxShadow(
                                          color: Color(0x33000000),
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      left: 283,
                      top: 403,
                      child: Container(
                        width: 74,
                        height: 68,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('lib/images/mapa.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    // NAV LATERAL
                    if (_isNavOpen)
                      Positioned.fill(
                        child: Row(
                          children: [
                            Nav(userId: widget.userId),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() => _isNavOpen = false);
                                },
                                child: Container(
                                  color: Colors.black.withOpacity(0.3),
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
