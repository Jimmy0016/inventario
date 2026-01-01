import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _cerrarSesion(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          children: [
            _crearBoton(
              context,
              icono: Icons.lock,
              texto: 'Stock',
              ruta: '/stock',
            ),
            _crearBoton(
              context,
              icono: Icons.inventory,
              texto: 'Inventario',
              ruta: '/inventario',
            ),
            _crearBoton(
              context,
              icono: Icons.assignment,
              texto: 'Registro de Envíos',
              ruta: '/reportes',
            ),
            ElevatedButton.icon(
              onPressed: () => _cerrarSesion(context),
              icon: const Icon(Icons.logout),
              label: const Text('Cerrar sesión'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearBoton(BuildContext context,
      {required IconData icono, required String texto, required String ruta}) {
    return ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, ruta),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.all(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, size: 40),
          const SizedBox(height: 10),
          Text(texto, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
