import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/recover.dart';
import 'package:proyectoui_ux/screens/welcome.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final SqliteHandeler _dbHandler = SqliteHandeler();

  bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor ingresa correo y contraseña'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final db = await _dbHandler.getDb();

      //Busqueda del usuario
      final result = await db.query(
        'usuario',
        where: 'correo = ? AND contrasena = ?',
        whereArgs: [email, password],
      );

      if (result.isNotEmpty) {
      
        final int userId = result.first['id'] as int;

 
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Bienvenido(userId: userId),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Correo o contraseña incorrectos'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al iniciar sesión: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => loading = false);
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
                    Positioned(
                      left: 0,
                      top: 10,
                      child: SizedBox(width: 375, height: 44),
                    ),

                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 739,
                        decoration: const BoxDecoration(color: Colors.white),
                        child: Stack(
                          children: [
                            const Positioned(
                              left: 43,
                              top: 317,
                              child: SizedBox(
                                width: 307,
                                height: 22,
                                child: Text(
                                  'Inicia sesión ahora',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF212121),
                                    fontSize: 15,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),

                          
                            Positioned(
                              left: 27,
                              top: 352,
                              child: Container(
                                width: 339,
                                height: 59,
                                decoration: ShapeDecoration(
                                  color: const Color(0xFFEEEEEE),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: TextField(
                                    controller: emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontFamily: 'Outfit',
                                    ),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Correo electrónico",
                                      hintStyle: TextStyle(
                                        color: Color(0xFF666161),
                                        fontSize: 15,
                                        fontFamily: 'Outfit',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                           
                            Positioned(
                              left: 27,
                              top: 421,
                              child: Container(
                                width: 339,
                                height: 59,
                                decoration: ShapeDecoration(
                                  color: const Color(0xFFEEEEEE),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: TextField(
                                    controller: passwordController,
                                    obscureText: true,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontFamily: 'Outfit',
                                    ),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Contraseña",
                                      hintStyle: TextStyle(
                                        color: Color(0xFF666161),
                                        fontSize: 15,
                                        fontFamily: 'Outfit',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                         
                            Positioned(
                              left: 17,
                              top: 537,
                              child: GestureDetector(
                                onTap: loading ? null : loginUser,
                                child: Container(
                                  width: 359,
                                  height: 59,
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFF32E0C4),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  child: Center(
                                    child: loading
                                        ? const CircularProgressIndicator(
                                            color: Colors.white,
                                          )
                                        : const Text(
                                            'Ingresar',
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

                        
                            Positioned(
                              left: 125,
                              top: 626,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const Recover(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Olvidé mi contraseña',
                                  style: TextStyle(
                                    color: Color(0xFF32E0C4),
                                    fontSize: 15,
                                    fontFamily: 'Outfit',
                                  ),
                                ),
                              ),
                            ),

                            const Positioned(
                              left: 17,
                              top: 240,
                              child: SizedBox(
                                width: 359,
                                height: 33,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    '¡Bienvenido!',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 0, 40, 17),
                                      fontSize: 48,
                                      fontFamily: 'Comfortaa',
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                   
                            Positioned(
                              left: 153,
                              top: 89,
                              child: Container(
                                width: 104,
                                height: 113,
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
