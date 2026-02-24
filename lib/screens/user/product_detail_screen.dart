import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/warehouse_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/product.dart';
import '../../models/movement_history.dart';
import 'package:intl/intl.dart';
import '../admin/add_edit_product_screen.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final warehouseProvider = Provider.of<WarehouseProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    
    final sourceWarehouse =
        warehouseProvider.getWarehouseById(product.sourceWarehouseId);
    final destWarehouse =
        warehouseProvider.getWarehouseById(product.destinationWarehouseId);
    final movementHistory = productProvider.getMovementHistory(product.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: authProvider.canManageProducts()
            ? [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AddEditProductScreen(product: product),
                      ),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete Product'),
                        content: const Text(
                            'Are you sure you want to delete this product?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context, true),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      await productProvider.deleteProduct(product.id);
                      if (context.mounted) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Product deleted successfully')),
                        );
                      }
                    }
                  },
                ),
              ]
            : null,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Status Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _getStatusColor(product.status),
                  _getStatusColor(product.status).withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.white, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Current Status',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        _getStatusText(product.status),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Product Information Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Product Information',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Divider(height: 24),
                  _buildInfoRow('PNR Number', product.pnr, Icons.qr_code),
                  _buildInfoRow('Product Name', product.name, Icons.inventory),
                  _buildInfoRow('Type', product.type, Icons.category),
                  _buildInfoRow(
                      'Quantity', '${product.quantity} units', Icons.numbers),
                  _buildInfoRow(
                      'Weight', '${product.weight} kg', Icons.scale),
                  _buildInfoRow(
                      'Description', product.description, Icons.description),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Location Information Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location Information',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Divider(height: 24),
                  _buildWarehouseInfo(
                    'Source Warehouse',
                    sourceWarehouse?.name ?? 'Unknown',
                    sourceWarehouse?.city ?? '',
                    Icons.warehouse,
                  ),
                  const SizedBox(height: 12),
                  _buildWarehouseInfo(
                    'Destination Warehouse',
                    destWarehouse?.name ?? 'Unknown',
                    destWarehouse?.city ?? '',
                    Icons.location_on,
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow('Current Location', product.currentLocation,
                      Icons.pin_drop),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Timeline Information Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Timeline',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Divider(height: 24),
                  _buildInfoRow(
                    'Dispatch Date',
                    DateFormat('MMM dd, yyyy').format(product.dispatchDate),
                    Icons.calendar_today,
                  ),
                  if (product.estimatedDelivery != null)
                    _buildInfoRow(
                      'Estimated Delivery',
                      DateFormat('MMM dd, yyyy')
                          .format(product.estimatedDelivery!),
                      Icons.schedule,
                    ),
                  if (product.actualDelivery != null)
                    _buildInfoRow(
                      'Actual Delivery',
                      DateFormat('MMM dd, yyyy').format(product.actualDelivery!),
                      Icons.check_circle,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Movement History Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Movement History',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const Spacer(),
                      Chip(
                        label: Text('${movementHistory.length} events'),
                        backgroundColor:
                            Theme.of(context).primaryColor.withOpacity(0.1),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  if (movementHistory.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('No movement history available'),
                      ),
                    )
                  else
                    ...movementHistory.map((history) =>
                        _buildMovementHistoryItem(context, history)).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWarehouseInfo(
      String label, String name, String city, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (city.isNotEmpty)
                Text(
                  city,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMovementHistoryItem(
      BuildContext context, MovementHistory history) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 2,
                height: 40,
                color: Colors.grey[300],
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  history.status,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  history.location,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
                if (history.remarks != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    history.remarks!,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd, yyyy - hh:mm a').format(history.timestamp),
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(ProductStatus status) {
    switch (status) {
      case ProductStatus.atSource:
        return Colors.purple;
      case ProductStatus.inTransit:
        return Colors.orange;
      case ProductStatus.atDestination:
        return Colors.blue;
      case ProductStatus.delivered:
        return Colors.green;
    }
  }

  String _getStatusText(ProductStatus status) {
    switch (status) {
      case ProductStatus.atSource:
        return 'At Source Warehouse';
      case ProductStatus.inTransit:
        return 'In Transit';
      case ProductStatus.atDestination:
        return 'At Destination';
      case ProductStatus.delivered:
        return 'Delivered';
    }
  }
}
