import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/producto.dart';
import '../widgets/producto_card.dart';
import 'carrito_page.dart';

class InventarioPage extends StatefulWidget {
  const InventarioPage({super.key});

  @override
  State<InventarioPage> createState() => _InventarioPageState();
}

class _InventarioPageState extends State<InventarioPage> {
  List<Producto> productos = [];
  List<Producto> carrito = [];

  @override
  void initState() {
    super.initState();
    cargarProductos();
  }

  Future<void> cargarProductos() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('productos')
        .where('stock', isGreaterThan: 0)
        .get();

    setState(() {
      productos = snapshot.docs.map((doc) {
        return Producto.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  void agregarAlCarrito(Producto producto) {
    setState(() {
      carrito.add(producto);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${producto.nombre} agregado al carrito')),
    );
  }

  void irAlCarrito() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CarritoPage(productosEnCarrito: carrito),
      ),
    ).then((_) => setState(() {
          carrito.clear();
        }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: irAlCarrito,
          ),
        ],
      ),
      body: productos.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final producto = productos[index];
                return ProductoCard(
                  producto: producto,
                  onAgregarAlCarrito: () => agregarAlCarrito(producto),
                );
              },
            ),
    );
  }
}
