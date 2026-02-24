import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/warehouse_provider.dart';
import '../../models/product.dart';
import '../../services/mock_data_service.dart';
import 'package:uuid/uuid.dart';

class AddEditProductScreen extends StatefulWidget {
  final Product? product;

  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _pnrController;
  late TextEditingController _nameController;
  late TextEditingController _typeController;
  late TextEditingController _quantityController;
  late TextEditingController _descriptionController;
  late TextEditingController _weightController;
  
  String? _selectedSourceWarehouse;
  String? _selectedDestWarehouse;
  ProductStatus _selectedStatus = ProductStatus.atSource;
  DateTime _dispatchDate = DateTime.now();
  DateTime? _estimatedDelivery;

  bool get isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    
    if (isEditing) {
      final p = widget.product!;
      _pnrController = TextEditingController(text: p.pnr);
      _nameController = TextEditingController(text: p.name);
      _typeController = TextEditingController(text: p.type);
      _quantityController = TextEditingController(text: p.quantity.toString());
      _descriptionController = TextEditingController(text: p.description);
      _weightController = TextEditingController(text: p.weight.toString());
      _selectedSourceWarehouse = p.sourceWarehouseId;
      _selectedDestWarehouse = p.destinationWarehouseId;
      _selectedStatus = p.status;
      _dispatchDate = p.dispatchDate;
      _estimatedDelivery = p.estimatedDelivery;
    } else {
      _pnrController = TextEditingController(text: MockDataService.generatePNR());
      _nameController = TextEditingController();
      _typeController = TextEditingController();
      _quantityController = TextEditingController();
      _descriptionController = TextEditingController();
      _weightController = TextEditingController();
      _estimatedDelivery = DateTime.now().add(const Duration(days: 3));
    }
  }

  @override
  void dispose() {
    _pnrController.dispose();
    _nameController.dispose();
    _typeController.dispose();
    _quantityController.dispose();
    _descriptionController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedSourceWarehouse == null || _selectedDestWarehouse == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select warehouses')),
      );
      return;
    }

    final warehouseProvider = Provider.of<WarehouseProvider>(context, listen: false);
    final sourceWarehouse = warehouseProvider.getWarehouseById(_selectedSourceWarehouse!);
    
    final product = Product(
      id: isEditing ? widget.product!.id : const Uuid().v4(),
      pnr: _pnrController.text,
      name: _nameController.text,
      type: _typeController.text,
      quantity: int.parse(_quantityController.text),
      sourceWarehouseId: _selectedSourceWarehouse!,
      destinationWarehouseId: _selectedDestWarehouse!,
      status: _selectedStatus,
      dispatchDate: _dispatchDate,
      estimatedDelivery: _estimatedDelivery,
      description: _descriptionController.text,
      weight: double.parse(_weightController.text),
      currentLocation: sourceWarehouse?.name ?? 'Unknown',
    );

    final productProvider = Provider.of<ProductProvider>(context, listen: false);
    
    if (isEditing) {
      await productProvider.updateProduct(widget.product!.id, product);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product updated successfully')),
        );
      }
    } else {
      await productProvider.addProduct(product);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product added successfully')),
        );
      }
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final warehouseProvider = Provider.of<WarehouseProvider>(context);
    final warehouses = warehouseProvider.warehouses;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Product' : 'Add Product'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _pnrController,
              decoration: const InputDecoration(
                labelText: 'PNR Number',
                prefixIcon: Icon(Icons.qr_code),
              ),
              readOnly: true,
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Product Name',
                prefixIcon: Icon(Icons.inventory),
              ),
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _typeController,
              decoration: const InputDecoration(
                labelText: 'Product Type',
                prefixIcon: Icon(Icons.category),
              ),
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _quantityController,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                prefixIcon: Icon(Icons.numbers),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Required';
                if (int.tryParse(value!) == null) return 'Invalid number';
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _weightController,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                prefixIcon: Icon(Icons.scale),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value?.isEmpty ?? true) return 'Required';
                if (double.tryParse(value!) == null) return 'Invalid number';
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            DropdownButtonFormField<String>(
              value: _selectedSourceWarehouse,
              decoration: const InputDecoration(
                labelText: 'Source Warehouse',
                prefixIcon: Icon(Icons.warehouse),
              ),
              items: warehouses.map((w) {
                return DropdownMenuItem(
                  value: w.id,
                  child: Text(w.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedSourceWarehouse = value;
                });
              },
              validator: (value) => value == null ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            
            DropdownButtonFormField<String>(
              value: _selectedDestWarehouse,
              decoration: const InputDecoration(
                labelText: 'Destination Warehouse',
                prefixIcon: Icon(Icons.location_on),
              ),
              items: warehouses.map((w) {
                return DropdownMenuItem(
                  value: w.id,
                  child: Text(w.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDestWarehouse = value;
                });
              },
              validator: (value) => value == null ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            
            DropdownButtonFormField<ProductStatus>(
              value: _selectedStatus,
              decoration: const InputDecoration(
                labelText: 'Status',
                prefixIcon: Icon(Icons.info),
              ),
              items: ProductStatus.values.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(status.toString().split('.').last),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedStatus = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
              validator: (value) =>
                  value?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: _saveProduct,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  isEditing ? 'UPDATE PRODUCT' : 'ADD PRODUCT',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
