import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SubcategoriaDropdown extends StatefulWidget {
  final DocumentReference? categoriaSeleccionada;
  final Function(DocumentReference?) onSubcategoriaSeleccionada;
  final DocumentReference? subcategoriaInicial;

  const SubcategoriaDropdown({
    Key? key,
    required this.categoriaSeleccionada,
    required this.onSubcategoriaSeleccionada,
    this.subcategoriaInicial,
  }) : super(key: key);

  @override
  _SubcategoriaDropdownState createState() => _SubcategoriaDropdownState();
}

class _SubcategoriaDropdownState extends State<SubcategoriaDropdown> {
  DocumentReference? _subcategoriaSeleccionada;
  List<DocumentSnapshot> _subcategorias = [];

  @override
  void initState() {
    super.initState();
    _subcategoriaSeleccionada = widget.subcategoriaInicial;
    _cargarSubcategorias();
  }

  @override
  void didUpdateWidget(SubcategoriaDropdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categoriaSeleccionada != widget.categoriaSeleccionada) {
      _subcategoriaSeleccionada = null;
      _cargarSubcategorias();
    }
  }

  Future<void> _cargarSubcategorias() async {
    if (widget.categoriaSeleccionada == null) {
      setState(() => _subcategorias = []);
      return;
    }

    final snapshot = await widget.categoriaSeleccionada!
        .collection('subcategorias')
        .get();

    setState(() {
      _subcategorias = snapshot.docs;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<DocumentReference>(
      value: _subcategoriaSeleccionada,
      decoration: InputDecoration(
        labelText: 'Subcategoría',
        border: OutlineInputBorder(),
      ),
      items: _subcategorias.map((doc) {
        return DropdownMenuItem<DocumentReference>(
          value: doc.reference,
          child: Text(doc['nombre'] ?? 'Sin nombre'),
        );
      }).toList(),
      onChanged: (valor) {
        setState(() {
          _subcategoriaSeleccionada = valor;
        });
        widget.onSubcategoriaSeleccionada(valor);
      },
    );
  }
}
