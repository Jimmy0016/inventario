import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StockPage extends StatefulWidget {
  const StockPage({super.key});

  @override
  State<StockPage> createState() => _StockPageState();
}

class _StockPageState extends State<StockPage> {
  final TextEditingController _passwordController = TextEditingController();
  String? _storedPassword;
  bool _isSettingPassword = false;

  @override
  void initState() {
    super.initState();
    _cargarPassword();
  }

  Future<void> _cargarPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _storedPassword = prefs.getString('stock_password');
      _isSettingPassword = _storedPassword == null;
    });
  }

  Future<void> _guardarPassword(String password) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('stock_password', password);
  }

  void _validarPassword() {
    if (_isSettingPassword) {
      _guardarPassword(_passwordController.text);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contraseña guardada')),
      );
      setState(() {
        _isSettingPassword = false;
        _storedPassword = _passwordController.text;
      });
      _abrirCrudStock();
    } else {
      if (_passwordController.text == _storedPassword) {
        _abrirCrudStock();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Contraseña incorrecta')),
        );
      }
    }
  }

  void _abrirCrudStock() {
    Navigator.pushNamed(context, '/crud_stock'); // Debes crear esta ruta
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acceso a Stock')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              _isSettingPassword
                  ? 'Establece una nueva contraseña:'
                  : 'Ingresa la contraseña:',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _validarPassword,
              child: Text(_isSettingPassword ? 'Guardar' : 'Ingresar'),
            ),
          ],
        ),
      ),
    );
  }
}
