import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfigurarContrasenaPage extends StatefulWidget {
  const ConfigurarContrasenaPage({Key? key}) : super(key: key);

  @override
  State<ConfigurarContrasenaPage> createState() => _ConfigurarContrasenaPageState();
}

class _ConfigurarContrasenaPageState extends State<ConfigurarContrasenaPage> {
  final _actualController = TextEditingController();
  final _nuevaController = TextEditingController();
  final _confirmarController = TextEditingController();
  String? _mensaje;

  Future<void> _guardarContrasena() async {
    final prefs = await SharedPreferences.getInstance();
    final contrasenaGuardada = prefs.getString('contrasenaStock') ?? 'admin123';

    if (_actualController.text != contrasenaGuardada) {
      setState(() => _mensaje = 'La contraseña actual es incorrecta');
      return;
    }

    if (_nuevaController.text != _confirmarController.text) {
      setState(() => _mensaje = 'Las nuevas contraseñas no coinciden');
      return;
    }

    if (_nuevaController.text.isEmpty) {
      setState(() => _mensaje = 'La nueva contraseña no puede estar vacía');
      return;
    }

    await prefs.setString('contrasenaStock', _nuevaController.text);
    setState(() => _mensaje = 'Contraseña actualizada correctamente');
    _actualController.clear();
    _nuevaController.clear();
    _confirmarController.clear();
  }

  @override
  void dispose() {
    _actualController.dispose();
    _nuevaController.dispose();
    _confirmarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurar Contraseña')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _actualController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña actual',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nuevaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Nueva contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _confirmarController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirmar nueva contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _guardarContrasena,
              child: const Text('Guardar contraseña'),
            ),
            if (_mensaje != null) ...[
              const SizedBox(height: 16),
              Text(
                _mensaje!,
                style: TextStyle(
                  color: _mensaje!.contains('correctamente') ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
