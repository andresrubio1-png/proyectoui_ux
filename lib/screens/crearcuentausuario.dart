import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/welcome.dart';
import 'package:proyectoui_ux/handlers/sqlite_handeler.dart';

class Crearcuentaregular extends StatefulWidget {
  const Crearcuentaregular({super.key});

  @override
  State<Crearcuentaregular> createState() => _CrearcuentaregularState();
}

class _CrearcuentaregularState extends State<Crearcuentaregular> {
  final nombreController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  final SqliteHandeler _dbHandler = SqliteHandeler();

  bool loading = false;

  Future<void> registrarUsuario() async {
    final nombre = nombreController.text.trim();
    final email = emailController.text.trim();
    final pass = passController.text.trim();
    final confirmPass = confirmPassController.text.trim();

    if (pass != confirmPass) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Las contraseñas no coinciden"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (email.isEmpty || pass.isEmpty || nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Completa todos los campos"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final db = await _dbHandler.getDb();

      // 1. Verificar si ya existe un usuario con ese correo
      final existing = await db.query(
        'usuario',
        where: 'correo = ?',
        whereArgs: [email],
      );

      if (existing.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Ya existe una cuenta con este correo"),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => loading = false);
        return;
      }

      // 2. Insertar el nuevo usuario y obtener el userId
      final int userId = await db.insert(
        'usuario',
        {
          'nombre': nombre,
          'apellido': '',   // por ahora vacío
          'telefono': '',   // por ahora vacío
          'correo': email,
          'contrasena': pass,
        },
      );

      // (Opcional) crear de una vez su historial médico vacío
      await db.insert('historial', {
        'usuario_id': userId,
      });

      // 3. Navegar a la pantalla Bienvenido con el userId
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => Bienvenido(userId: userId),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error al crear la cuenta: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => loading = false);
  }

  @override
  void dispose() {
    nombreController.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double vh = MediaQuery.of(context).size.height;
    final double containerH = math.max(vh, 1051);

    return Scaffold(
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
                    // Fondo blanco
                    Positioned(
                      left: 0,
                      top: 65,
                      child: Container(
                        width: 390,
                        height: 739,
                        clipBehavior: Clip.antiAlias,
                        decoration: const BoxDecoration(color: Colors.white),
                      ),
                    ),

                    // LOGO
                    Positioned(
                      left: 143,
                      top: 95,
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

                    // TEXTO DESCRIPTIVO
                    Positioned(
                      left: 51,
                      top: 261,
                      child: SizedBox(
                        width: 283,
                        height: 105,
                        child: Text(
                          'Llena el siguiente formulario con tus datos personales. Crea una contraseña y registra una cuenta de correo electrónico. ',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF666161),
                            fontSize: 18,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    // Nombre
                    Positioned(
                      left: 22,
                      top: 397,
                      child: Container(
                        width: 339,
                        height: 59,
                        decoration: _inputDeco(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: TextField(
                            controller: nombreController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Nombre completo',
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

                    // Email
                    Positioned(
                      left: 22,
                      top: 466,
                      child: Container(
                        width: 339,
                        height: 59,
                        decoration: _inputDeco(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: TextField(
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Correo electrónico',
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

                    // Contraseña
                    Positioned(
                      left: 22,
                      top: 535,
                      child: Container(
                        width: 339,
                        height: 59,
                        decoration: _inputDeco(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: TextField(
                            controller: passController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Contraseña',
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

                    // Confirmar contraseña
                    Positioned(
                      left: 22,
                      top: 604,
                      child: Container(
                        width: 339,
                        height: 59,
                        decoration: _inputDeco(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: TextField(
                            controller: confirmPassController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Confirmar contraseña',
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

                    // BOTÓN CREAR
                    Positioned(
                      left: 13,
                      top: 707,
                      child: GestureDetector(
                        onTap: loading ? null : registrarUsuario,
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
                                    "Crear",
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

                    // Título
                    const Positioned(
                      left: 15,
                      top: 227,
                      child: SizedBox(
                        width: 359,
                        height: 38,
                        child: Text(
                          'Nueva cuenta',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF212121),
                            fontSize: 24,
                            fontFamily: 'Comfortaa',
                            fontWeight: FontWeight.w700,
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
      ),
    );
  }

  ShapeDecoration _inputDeco() {
    return ShapeDecoration(
      color: const Color(0xFFEEEEEE),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      shadows: const [
        BoxShadow(
          color: Color(0x1E000000),
          blurRadius: 1,
          offset: Offset(0, 2),
        )
      ],
    );
  }
}
