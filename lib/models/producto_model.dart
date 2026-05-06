import 'package:cloud_firestore/cloud_firestore.dart';

class ProductoModel {
  String? id;
  String nombre;
  String descripcion;
  double precio;
  String categoria;
  String imagen;
  bool disponible;
  int stock;
  DateTime fechaCreacion;

  ProductoModel({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    required this.imagen,
    required this.disponible,
    required this.stock,
    required this.fechaCreacion,
  });

  factory ProductoModel.fromMap(Map<String, dynamic> data, String documentId) {
    return ProductoModel(
      id: documentId,
      nombre: data['nombre'] ?? '',
      descripcion: data['descripcion'] ?? '',
      precio: (data['precio'] ?? 0.0).toDouble(),
      categoria: data['categoria'] ?? '',
      imagen: data['imagen'] ?? '',
      disponible: data['disponible'] ?? true,
      stock: data['stock'] ?? 0,
      fechaCreacion: (data['fecha_creacion'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'categoria': categoria,
      'imagen': imagen,
      'disponible': disponible,
      'stock': stock,
      'fecha_creacion': Timestamp.fromDate(fechaCreacion),
    };
  }
}
