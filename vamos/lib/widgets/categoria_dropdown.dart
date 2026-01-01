import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CategoriaDropdown extends StatefulWidget {
  final Function(DocumentReference?) onCategoriaSeleccionada;
  final DocumentReference? categoriaInicial;

  const CategoriaDropdown({
    Key? key,
    required this.onCategoriaSeleccionada,
    this.categoriaInicial,
  }) : super(key: key);

  @override
  _CategoriaDropdownState createState() => _CategoriaDropdownState();
}

class _CategoriaDropdownState extends State<CategoriaDropdown> {
  DocumentReference? _categoriaSeleccionada;
  List<DocumentSnapshot> _categorias = [];

  @override
  void initState() {
    super.initState();
    _categoriaSeleccionada = widget.categoriaInicial;
    _cargarCategorias();
  }

  Future<void> _cargarCategorias() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('categorias').get();

    setState(() {
      _categorias = snapshot.docs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<DocumentReference>(
      value: _categoriaSeleccionada,
      decoration: InputDecoration(
        labelText: 'Categoría',
        border: OutlineInputBorder(),
      ),
      items: _categorias.map((doc) {
        return DropdownMenuItem<DocumentReference>(
          value: doc.reference,
          child: Text(doc['nombre'] ?? 'Sin nombre'),
        );
      }).toList(),
      onChanged: (valor) {
        setState(() {
          _categoriaSeleccionada = valor;
        });
        widget.onCategoriaSeleccionada(valor);
      },
    );
  }
}
