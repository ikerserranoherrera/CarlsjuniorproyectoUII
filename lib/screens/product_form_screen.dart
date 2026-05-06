import 'package:flutter/material.dart';
import '../models/producto_model.dart';
import '../services/firestore_service.dart';
import '../widgets/action_buttons.dart';
import '../widgets/custom_appbar.dart';
import '../theme/app_theme.dart';

class ProductFormScreen extends StatefulWidget {
  final ProductoModel? producto;

  const ProductFormScreen({Key? key, this.producto}) : super(key: key);

  @override
  _ProductFormScreenState createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirestoreService _firestoreService = FirestoreService();

  late TextEditingController _nombreController;
  late TextEditingController _descripcionController;
  late TextEditingController _precioController;
  late TextEditingController _imagenController;
  late TextEditingController _stockController;

  String _categoriaSeleccionada = 'Thickburgers';
  bool _disponible = true;
  bool _isLoading = false;

  final List<String> _categorias = [
    'Thickburgers',
    'Chicken',
    'Sides',
    'Shakes',
    'Bebidas'
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.producto;
    _nombreController = TextEditingController(text: p?.nombre ?? '');
    _descripcionController = TextEditingController(text: p?.descripcion ?? '');
    _precioController = TextEditingController(text: p?.precio.toString() ?? '');
    _imagenController = TextEditingController(text: p?.imagen ?? '');
    _stockController = TextEditingController(text: p?.stock.toString() ?? '');

    if (p != null) {
      _categoriaSeleccionada = _categorias.contains(p.categoria)
          ? p.categoria
          : _categorias.first;
      _disponible = p.disponible;
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _imagenController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  void _saveProduct() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      final producto = ProductoModel(
        id: widget.producto?.id,
        nombre: _nombreController.text.trim(),
        descripcion: _descripcionController.text.trim(),
        precio: double.parse(_precioController.text.trim()),
        categoria: _categoriaSeleccionada,
        imagen: _imagenController.text.trim(),
        disponible: _disponible,
        stock: int.parse(_stockController.text.trim()),
        fechaCreacion: widget.producto?.fechaCreacion ?? DateTime.now(),
      );

      try {
        if (widget.producto == null) {
          await _firestoreService.addProducto(producto);
        } else {
          await _firestoreService.updateProducto(producto);
        }
        if (mounted) {
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              backgroundColor: AppTheme.errorColor,
            ),
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.producto != null;

    return Scaffold(
      appBar: CustomAppBar(
        title: isEditing ? 'Editar Producto' : 'Nuevo Producto',
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(labelText: 'Descripción'),
                maxLines: 3,
                validator: (value) =>
                    value == null || value.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _precioController,
                      decoration: const InputDecoration(labelText: 'Precio (\$)'),
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true),
                      validator: (value) =>
                          value == null || value.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _stockController,
                      decoration: const InputDecoration(labelText: 'Stock'),
                      keyboardType: TextInputType.number,
                      validator: (value) =>
                          value == null || value.isEmpty ? 'Requerido' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _categoriaSeleccionada,
                decoration: const InputDecoration(labelText: 'Categoría'),
                items: _categorias
                    .map((cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _categoriaSeleccionada = value);
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imagenController,
                decoration: const InputDecoration(labelText: 'URL Imagen'),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Disponible para venta'),
                activeColor: AppTheme.secondaryColor,
                value: _disponible,
                onChanged: (value) => setState(() => _disponible = value),
              ),
              const SizedBox(height: 32),
              ActionButton(
                text: 'GUARDAR',
                onPressed: _saveProduct,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
