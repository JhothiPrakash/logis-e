import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../providers/warehouse_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/product.dart';
import 'product_detail_screen.dart';
import 'package:intl/intl.dart';

class AllProductsScreen extends StatelessWidget {
  const AllProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final warehouseProvider = Provider.of<WarehouseProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final products = productProvider.products;

    return Scaffold(
      body: products.isEmpty
          ? const Center(
              child: Text('No products found'),
            )
          : RefreshIndicator(
              onRefresh: () async {
                productProvider.loadProducts();
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final sourceWarehouse =
                      warehouseProvider.getWarehouseById(product.sourceWarehouseId);
                  final destWarehouse = warehouseProvider
                      .getWarehouseById(product.destinationWarehouseId);

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _getStatusColor(product.status).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.inventory_2,
                          color: _getStatusColor(product.status),
                        ),
                      ),
                      title: Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text('PNR: ${product.pnr}'),
                          Text('Type: ${product.type}'),
                          Text('Quantity: ${product.quantity}'),
                          Text(
                            '${sourceWarehouse?.city ?? 'N/A'} → ${destWarehouse?.city ?? 'N/A'}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(product.status).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _getStatusText(product.status),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: _getStatusColor(product.status),
                              ),
                            ),
                          ),
                          if (authProvider.canManageProducts()) ...[
                            const SizedBox(height: 4),
                            Icon(Icons.edit, size: 16, color: Colors.grey[600]),
                          ],
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailScreen(product: product),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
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
        return 'At Source';
      case ProductStatus.inTransit:
        return 'In Transit';
      case ProductStatus.atDestination:
        return 'At Destination';
      case ProductStatus.delivered:
        return 'Delivered';
    }
  }
}
