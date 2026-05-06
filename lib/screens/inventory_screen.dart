import 'package:flutter/material.dart';
import '../models/producto_model.dart';
import '../services/firestore_service.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/product_card.dart';
import '../theme/app_theme.dart';
import 'product_form_screen.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({Key? key}) : super(key: key);

  @override
  _InventoryScreenState createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final FirestoreService _firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Inventario Productos'),
      body: StreamBuilder<List<ProductoModel>>(
        stream: _firestoreService.getProductos(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Algo salió mal'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
                child: CircularProgressIndicator(color: AppTheme.secondaryColor));
          }

          final productos = snapshot.data ?? [];

          if (productos.isEmpty) {
            return const Center(child: Text('No hay productos en el inventario.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: productos.length,
            itemBuilder: (context, index) {
              final producto = productos[index];
              return Dismissible(
                key: Key(producto.id!),
                background: Container(
                  color: AppTheme.errorColor,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) {
                  _firestoreService.deleteProducto(producto.id!);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${producto.nombre} eliminado')),
                  );
                },
                child: ProductCard(
                  producto: producto,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductFormScreen(producto: producto),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.secondaryColor,
        foregroundColor: AppTheme.primaryColor,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormScreen()),
          );
        },
      ),
    );
  }
}
