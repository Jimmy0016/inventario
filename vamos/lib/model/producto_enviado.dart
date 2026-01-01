import 'package:cloud_firestore/cloud_firestore.dart';

class ProductoEnviado {
  final String id;
  final String nombre;
  final String marca;
  final String descripcion;
  final String imagenUrl;
  final String presentacion;
  final int cantidadEnviada;
  final DateTime fechaEnvio;
  final DocumentReference categoriaRef;
  final DocumentReference subcategoriaRef;

  ProductoEnviado({
    required this.id,
    required this.nombre,
    required this.marca,
    required this.descripcion,
    required this.imagenUrl,
    required this.presentacion,
    required this.cantidadEnviada,
    required this.fechaEnvio,
    required this.categoriaRef,
    required this.subcategoriaRef,
  });

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'marca': marca,
      'descripcion': descripcion,
      'imagenUrl': imagenUrl,
      'presentacion': presentacion,
      'cantidadEnviada': cantidadEnviada,
      'fechaEnvio': fechaEnvio,
      'categoriaRef': categoriaRef,
      'subcategoriaRef': subcategoriaRef,
    };
  }

  factory ProductoEnviado.fromMap(Map<String, dynamic> map, String id) {
    return ProductoEnviado(
      id: id,
      nombre: map['nombre'] ?? '',
      marca: map['marca'] ?? '',
      descripcion: map['descripcion'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      presentacion: map['presentacion'] ?? '',
      cantidadEnviada: map['cantidadEnviada'] ?? 0,
      fechaEnvio: (map['fechaEnvio'] as Timestamp).toDate(),
      categoriaRef: map['categoriaRef'],
      subcategoriaRef: map['subcategoriaRef'],
    );
  }
}
