import 'package:cloud_firestore/cloud_firestore.dart';

class Producto {
  final String? id;
  final String nombre;
  final String marca;
  final String descripcion;
  final String imagenUrl;
  final int stock;
  final String presentacion; // Ej: unidad, caja, kilo
  final DateTime fechaIngreso;
  final DateTime fechaVencimiento;
  final DocumentReference categoriaRef;
  final DocumentReference subcategoriaRef;
  final int? cantidad; // solo usado para el carrito

  Producto({
    this.id,
    required this.nombre,
    required this.marca,
    required this.descripcion,
    required this.imagenUrl,
    required this.stock,
    required this.presentacion,
    required this.fechaIngreso,
    required this.fechaVencimiento,
    required this.categoriaRef,
    required this.subcategoriaRef,
    this.cantidad,
  });

  // 🔁 Convertir a mapa para Firebase
  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'marca': marca,
      'descripcion': descripcion,
      'imagenUrl': imagenUrl,
      'stock': stock,
      'presentacion': presentacion,
      'fechaIngreso': fechaIngreso,
      'fechaVencimiento': fechaVencimiento,
      'categoriaRef': categoriaRef,
      'subcategoriaRef': subcategoriaRef,
      // No se guarda cantidad en Firestore, solo en carrito
    };
  }

  // 🔁 Crear desde Firestore
  factory Producto.fromMap(Map<String, dynamic> map, String id) {
    return Producto(
      id: id,
      nombre: map['nombre'] ?? '',
      marca: map['marca'] ?? '',
      descripcion: map['descripcion'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      stock: map['stock'] ?? 0,
      presentacion: map['presentacion'] ?? '',
      fechaIngreso: (map['fechaIngreso'] as Timestamp).toDate(),
      fechaVencimiento: (map['fechaVencimiento'] as Timestamp).toDate(),
      categoriaRef: map['categoriaRef'],
      subcategoriaRef: map['subcategoriaRef'],
    );
  }

  // 🧩 Copiar producto (útil para carrito)
  Producto copyWith({
    String? id,
    String? nombre,
    String? marca,
    String? descripcion,
    String? imagenUrl,
    int? stock,
    String? presentacion,
    DateTime? fechaIngreso,
    DateTime? fechaVencimiento,
    DocumentReference? categoriaRef,
    DocumentReference? subcategoriaRef,
    int? cantidad,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      marca: marca ?? this.marca,
      descripcion: descripcion ?? this.descripcion,
      imagenUrl: imagenUrl ?? this.imagenUrl,
      stock: stock ?? this.stock,
      presentacion: presentacion ?? this.presentacion,
      fechaIngreso: fechaIngreso ?? this.fechaIngreso,
      fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
      categoriaRef: categoriaRef ?? this.categoriaRef,
      subcategoriaRef: subcategoriaRef ?? this.subcategoriaRef,
      cantidad: cantidad ?? this.cantidad,
    );
  }
}
