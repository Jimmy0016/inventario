import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/producto.dart';
import '../model/producto_enviado.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Colecciones
  CollectionReference get productosRef => _db.collection('productos');
  CollectionReference get enviadosRef => _db.collection('enviados');

  /// 🔐 Autenticación
  Future<User?> login(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
    return cred.user;
  }

  Future<User?> register(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    return cred.user;
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;

  /// 📦 Guardar producto (agregar o editar)
  Future<void> guardarProducto(Producto producto, {String? id}) async {
    if (id != null) {
      await productosRef.doc(id).set(producto.toMap());
    } else {
      await productosRef.add(producto.toMap());
    }
  }

  /// ❌ Eliminar producto
  Future<void> eliminarProducto(String id) async {
    await productosRef.doc(id).delete();
  }

  /// 🔄 Obtener productos
  Future<List<Producto>> obtenerProductos() async {
    final snapshot = await productosRef.get();
    return snapshot.docs.map((doc) => Producto.fromMap(doc.data() as Map<String, dynamic>, doc.id)).toList();
  }

  /// 🛒 Guardar productos enviados desde el carrito
  Future<void> registrarProductosEnviados(List<ProductoEnviado> lista) async {
    for (var prod in lista) {
      await enviadosRef.add(prod.toMap());
      // Actualiza stock
      final productoRef = productosRef.doc(prod.idProducto);
      await _db.runTransaction((transaction) async {
        final snapshot = await transaction.get(productoRef);
        if (snapshot.exists) {
          final data = snapshot.data() as Map<String, dynamic>;
          final stockActual = data['stock'] ?? 0;
          final nuevoStock = stockActual - prod.cantidad;
          transaction.update(productoRef, {'stock': nuevoStock});
        }
      });
    }
  }

  /// 📈 Obtener productos enviados para reportes
  Future<List<ProductoEnviado>> obtenerProductosEnviados() async {
    final snapshot = await enviadosRef.get();
    return snapshot.docs.map((doc) => ProductoEnviado.fromMap(doc.data() as Map<String, dynamic>)).toList();
  }
}
