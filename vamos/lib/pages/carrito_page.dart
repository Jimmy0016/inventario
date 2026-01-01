import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../model/producto.dart';

class CarritoPage extends StatefulWidget {
  final List<Producto> carrito;
  final VoidCallback onCarritoVacio;

  const CarritoPage({Key? key, required this.carrito, required this.onCarritoVacio}) : super(key: key);

  @override
  _CarritoPageState createState() => _CarritoPageState();
}

class _CarritoPageState extends State<CarritoPage> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  void _confirmarEnvio() async {
    for (var producto in widget.carrito) {
      // Guardar en colección de envíos
      await _db.collection('envios').add({
        'productoId': producto.id,
        'nombre': producto.nombre,
        'fecha': DateTime.now(),
        'cantidad': producto.cantidad ?? 1,
        'presentacion': producto.presentacion,
      });

      // Descontar del stock
      final productoRef = _db.collection('productos').doc(producto.id);
      final doc = await productoRef.get();
      if (doc.exists) {
        final stockActual = doc['stock'] ?? 0;
        final nuevoStock = stockActual - (producto.cantidad ?? 1);
        await productoRef.update({'stock': nuevoStock});
      }
    }

    // Vaciar carrito
    widget.carrito.clear();
    widget.onCarritoVacio();

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Productos enviados con éxito')));
    Navigator.pop(context);
  }

  void _eliminarProducto(int index) {
    setState(() {
      widget.carrito.removeAt(index);
    });
    widget.onCarritoVacio();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrito de Compras'),
      ),
      body: widget.carrito.isEmpty
          ? const Center(child: Text('No hay productos en el carrito'))
          : ListView.builder(
              itemCount: widget.carrito.length,
              itemBuilder: (context, index) {
                final producto = widget.carrito[index];
                return Card(
                  child: ListTile(
                    leading: producto.imagen != null
                        ? Image.network(producto.imagen!, width: 50, height: 50, fit: BoxFit.cover)
                        : const Icon(Icons.image),
                    title: Text(producto.nombre),
                    subtitle: Text('${producto.cantidad ?? 1} x ${producto.presentacion}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _eliminarProducto(index),
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: widget.carrito.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: ElevatedButton.icon(
                onPressed: _confirmarEnvio,
                icon: const Icon(Icons.send),
                label: const Text('Confirmar Envío'),
              ),
            ),
    );
  }
}
