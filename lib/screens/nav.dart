import 'package:flutter/material.dart';
import 'package:proyectoui_ux/screens/chatbot.dart';
import 'package:proyectoui_ux/screens/citasmenu.dart';
import 'package:proyectoui_ux/screens/datospersonales.dart';
import 'package:proyectoui_ux/screens/historialmedico1.dart';
import 'package:proyectoui_ux/screens/homeapp.dart';
import 'package:proyectoui_ux/screens/mis_sintomas.dart';
import 'package:proyectoui_ux/screens/mismedicinas.dart';
import 'package:proyectoui_ux/screens/welcome.dart';

class Nav extends StatelessWidget {
  final int userId; 

  const Nav({
    super.key,
    required this.userId, 
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 260,
        height: double.infinity,
        color: const Color.fromARGB(255, 11, 44, 37),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 25, bottom: 15),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  Bienvenido(userId: userId)),
                  );
                },
                child: Row(
                  children: const [
                    Icon(
                      Icons.chevron_left,
                      color: Color(0xFF32E0C4),
                      size: 22,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Volver',
                      style: TextStyle(
                        color: Color(0xFF32E0C4),
                        fontSize: 16,
                        fontFamily: 'Comfortaa',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 70,
                    child: Image(
                      image: AssetImage('lib/images/4.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Usuario',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 12,
                      fontFamily: 'Comfortaa',
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

         
            _NavItem(
              icon: Icons.person_outline,
              text: 'Mi cuenta',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Datospersonales(userId: userId), 
                  ),
                );
              },
            ),

            _NavItem(
              icon: Icons.folder_copy_outlined,
              text: 'Historias Medicas',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Historiamedica1(userId: userId)
                  ),
                );
              },
            ),

            _NavItem(
              icon: Icons.medical_services_outlined,
              text: 'Consultas',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>  Citasmenu(userId: userId),
                  ),
                );
              },
            ),

            _NavItem(
              icon: Icons.sick_outlined,
              text: 'Sintomas',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  Mysintomas(userId: userId)),
                );
              },
            ),

            _NavItem(
              icon: Icons.medication,
              text: 'Medicamentos',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  Mismedicinas(userId: userId)),
                );
              },
            ),

            _NavItem(
              icon: Icons.vaccines,
              text: 'ChatBot',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Chat()),
                );
              },
            ),

            const Spacer(),

       
            _NavItem(
              icon: Icons.power_settings_new,
              text: 'Cerrar sesión',
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeApp()),
                  (route) => false,
                );
              },
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}


class _NavItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  const _NavItem({
    required this.icon,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Comfortaa',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
