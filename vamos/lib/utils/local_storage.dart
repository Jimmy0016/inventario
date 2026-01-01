import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static Future<void> guardarString(String clave, String valor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(clave, valor);
  }

  static Future<String?> obtenerString(String clave) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(clave);
  }

  static Future<void> guardarBool(String clave, bool valor) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(clave, valor);
  }

  static Future<bool?> obtenerBool(String clave) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(clave);
  }

  static Future<void> eliminar(String clave) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(clave);
  }

  static Future<void> limpiarTodo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
