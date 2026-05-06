import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/producto_model.dart';

class FirestoreService {
  final CollectionReference _productosCollection =
      FirebaseFirestore.instance.collection('productos');

  // Create
  Future<void> addProducto(ProductoModel producto) async {
    await _productosCollection.add(producto.toMap());
  }

  // Read
  Stream<List<ProductoModel>> getProductos() {
    return _productosCollection.orderBy('fecha_creacion', descending: true).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductoModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Update
  Future<void> updateProducto(ProductoModel producto) async {
    await _productosCollection.doc(producto.id).update(producto.toMap());
  }

  // Delete
  Future<void> deleteProducto(String id) async {
    await _productosCollection.doc(id).delete();
  }
}
