import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'stock_page.dart';

class AccesoStockPage extends StatefulWidget {
  const AccesoStockPage({Key? key}) : super(key: key);

  @override
  State<AccesoStockPage> createState() => _AccesoStockPageState();
}

class _AccesoStockPageState extends State<AccesoStockPage> {
  final TextEditingController _contrasenaController = TextEditingController();
  String? _error;

  Future<void> _verificarContrasena() async {
    final prefs = await SharedPreferences.getInstance();
    final contrasenaGuardada = prefs.getString('contrasenaStock') ?? 'admin123';

    if (_contrasenaController.text == contrasenaGuardada) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StockPage()),
      );
    } else {
      setState(() {
        _error = 'Contraseña incorrecta';
      });
    }
  }

  @override
  void dispose() {
    _contrasenaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acceso al Stock')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text('Ingrese la contraseña para acceder al stock:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            TextField(
              controller: _contrasenaController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Contraseña',
                border: const OutlineInputBorder(),
                errorText: _error,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _verificarContrasena,
              child: const Text('Acceder'),
            ),
          ],
        ),
      ),
    );
  }
}
