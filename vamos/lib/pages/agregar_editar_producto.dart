import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AgregarEditarProductoPage extends StatefulWidget {
  final DocumentReference categoriaRef;
  final DocumentReference? productoRef;
  final Map<String, dynamic>? productoExistente;

  const AgregarEditarProductoPage({
    Key? key,
    required this.categoriaRef,
    this.productoRef,
    this.productoExistente,
  }) : super(key: key);

  @override
  State<AgregarEditarProductoPage> createState() => _AgregarEditarProductoPageState();
}

class _AgregarEditarProductoPageState extends State<AgregarEditarProductoPage> {
  final _formKey = GlobalKey<FormState>();

  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _marcaController = TextEditingController();
  final _presentacionController = TextEditingController();
  final _stockController = TextEditingController();
  final _imagenUrlController = TextEditingController();

  DateTime? _fechaIngreso;
  DateTime? _fechaVencimiento;

  @override
  void initState() {
    super.initState();
    if (widget.productoExistente != null) {
      final p = widget.productoExistente!;
      _nombreController.text = p['nombre'] ?? '';
      _descripcionController.text = p['descripcion'] ?? '';
      _marcaController.text = p['marca'] ?? '';
      _presentacionController.text = p['presentacion'] ?? '';
      _stockController.text = (p['stock'] ?? '').toString();
      _imagenUrlController.text = p['imagenUrl'] ?? '';
      _fechaIngreso = (p['fechaIngreso'] as Timestamp?)?.toDate();
      _fechaVencimiento = (p['fechaVencimiento'] as Timestamp?)?.toDate();
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _marcaController.dispose();
    _presentacionController.dispose();
    _stockController.dispose();
    _imagenUrlController.dispose();
    super.dispose();
  }

  Future<void> _guardarProducto() async {
    if (_formKey.currentState!.validate()) {
      final data = {
        'nombre': _nombreController.text.trim(),
        'descripcion': _descripcionController.text.trim(),
        'marca': _marcaController.text.trim(),
        'presentacion': _presentacionController.text.trim(),
        'stock': int.tryParse(_stockController.text.trim()) ?? 0,
        'fechaIngreso': _fechaIngreso,
        'fechaVencimiento': _fechaVencimiento,
        'imagenUrl': _imagenUrlController.text.trim(),
        'actualizadoEn': Timestamp.now(),
      };

      if (widget.productoRef != null) {
        // Editar
        await widget.productoRef!.set(data, SetOptions(merge: true));
      } else {
        // Agregar nuevo
        await widget.categoriaRef.collection('subcategorias').add({
          ...data,
          'creadoEn': Timestamp.now(),
        });
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(widget.productoRef != null ? 'Producto actualizado' : 'Producto agregado')),
      );

      Navigator.pop(context);
    }
  }

  Future<void> _seleccionarFecha(bool esIngreso) async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (fecha != null) {
      setState(() {
        if (esIngreso) {
          _fechaIngreso = fecha;
        } else {
          _fechaVencimiento = fecha;
        }
      });
    }
  }

  Widget _mostrarImagen() {
    final url = _imagenUrlController.text.trim();
    if (url.isEmpty) return const SizedBox(height: 150, child: Center(child: Text('Sin imagen')));
    return Image.network(
      url,
      height: 150,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Text('Error al cargar imagen'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.productoRef != null;
    return Scaffold(
      appBar: AppBar(title: Text(esEdicion ? 'Editar Producto' : 'Agregar Producto')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre del producto'),
                validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
              ),
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(labelText: 'Descripción'),
              ),
              TextFormField(
                controller: _marcaController,
                decoration: const InputDecoration(labelText: 'Marca'),
              ),
              TextFormField(
                controller: _presentacionController,
                decoration: const InputDecoration(labelText: 'Presentación (unidad, caja, etc.)'),
              ),
              TextFormField(
                controller: _stockController,
                decoration: const InputDecoration(labelText: 'Stock'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(_fechaIngreso == null
                        ? 'Fecha de ingreso no seleccionada'
                        : 'Ingreso: ${_fechaIngreso!.toLocal().toString().split(' ')[0]}'),
                  ),
                  TextButton(
                    onPressed: () => _seleccionarFecha(true),
                    child: const Text('Seleccionar ingreso'),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(_fechaVencimiento == null
                        ? 'Fecha de vencimiento no seleccionada'
                        : 'Vence: ${_fechaVencimiento!.toLocal().toString().split(' ')[0]}'),
                  ),
                  TextButton(
                    onPressed: () => _seleccionarFecha(false),
                    child: const Text('Seleccionar vencimiento'),
                  ),
                ],
              ),
              TextFormField(
                controller: _imagenUrlController,
                decoration: const InputDecoration(labelText: 'URL de la imagen'),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 10),
              _mostrarImagen(),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _guardarProducto,
                child: Text(esEdicion ? 'Actualizar Producto' : 'Guardar Producto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
