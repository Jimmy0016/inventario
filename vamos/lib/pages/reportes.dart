import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../model/producto_enviado.dart';

class ReportesPage extends StatefulWidget {
  const ReportesPage({super.key});

  @override
  State<ReportesPage> createState() => _ReportesPageState();
}

class _ReportesPageState extends State<ReportesPage> {
  List<ProductoEnviado> _productosEnviados = [];

  @override
  void initState() {
    super.initState();
    _cargarProductosEnviados();
  }

  Future<void> _cargarProductosEnviados() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('productos_enviados').get();

    final productos = snapshot.docs.map((doc) {
      return ProductoEnviado.fromMap(doc.data(), doc.id);
    }).toList();

    // Ordenar por cantidad descendente
    productos.sort((a, b) => b.cantidadEnviada.compareTo(a.cantidadEnviada));

    setState(() {
      _productosEnviados = productos;
    });
  }

  String _formatearFecha(DateTime fecha) {
    final format = DateFormat('dd/MM/yyyy');
    return format.format(fecha);
  }

  Future<void> _exportarExcel() async {
    final excel = Excel.createExcel();
    final Sheet sheet = excel['Reporte'];

    sheet.appendRow([
      'Nombre',
      'Marca',
      'Descripción',
      'imagenUrl',
      'presentación',
      'Cantidad Enviada',
      'Fecha de Envío',
      'Categoria Ref',
      'Sub Categoria Ref'
    ]);

    for (var p in _productosEnviados) {
      sheet.appendRow([
        p.nombre,
        p.marca,
        p.descripcion,
        p.presentacion,
        p.cantidadEnviada,
        p.imagenUrl,
        p.fechaEnvio,
        p.categoriaRef,
        p.subcategoriaRef
        _formatearFecha(p.fechaEnvio),
      ]);
    }

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/reporte_enviados.xlsx');
    await file.writeAsBytes(excel.encode()!);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('📊 Archivo Excel generado')),
    );

    await Share.shareXFiles([XFile(file.path)],
        text: 'Aquí está el reporte de productos enviados');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('📋 Reporte de Envíos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _exportarExcel,
          ),
        ],
      ),
      body: _productosEnviados.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _productosEnviados.length,
              itemBuilder: (context, index) {
                final producto = _productosEnviados[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(producto.imagenUrl),
                  ),
                  title: Text(producto.nombre),
                  subtitle: Text(
                      '${producto.marca} | ${producto.presentacion} • ${producto.cantidadEnviada} und.\n${_formatearFecha(producto.fechaEnvio)}'),
                  isThreeLine: true,
                );
              },
            ),
    );
  }
}
