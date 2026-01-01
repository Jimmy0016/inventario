import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CrudStockPage extends StatefulWidget {
  const CrudStockPage({super.key});

  @override
  State<CrudStockPage> createState() => _CrudStockPageState();
}

class _CrudStockPageState extends State<CrudStockPage> {
  final _categoriasRef = FirebaseFirestore.instance.collection('categorias');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Stock'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _categoriasRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar categorías'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final categorias = snapshot.data!.docs;

          return ListView.builder(
            itemCount: categorias.length,
            itemBuilder: (context, index) {
              final categoria = categorias[index];
              final nombreCategoria = categoria['nombre'];

              return ExpansionTile(
                title: Text('Categoría: $nombreCategoria'),
                children: [
                  StreamBuilder<QuerySnapshot>(
                    stream: categoria.reference.collection('subcategorias').snapshots(),
                    builder: (context, subSnapshot) {
                      if (!subSnapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final subcategorias = subSnapshot.data!.docs;

                      return Column(
                        children: subcategorias.map((subcat) {
                          final nombreSub = subcat['nombre'];
                          final stock = subcat['stock'] ?? 0;
                          return ListTile(
                            title: Text('Subcategoría: $nombreSub'),
                            subtitle: Text('Stock: $stock'),
                            onTap: () {
                              // TODO: Mostrar productos de esta subcategoría
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

