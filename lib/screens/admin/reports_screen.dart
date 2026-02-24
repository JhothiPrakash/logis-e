import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../../models/product.dart';
import 'package:intl/intl.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final products = productProvider.products;
    final stats = productProvider.getStatistics();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Summary Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Summary Report',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Divider(height: 24),
                  _buildReportRow('Total Products', stats['total'].toString()),
                  _buildReportRow('At Source', stats['atSource'].toString()),
                  _buildReportRow('In Transit', stats['inTransit'].toString()),
                  _buildReportRow('At Destination', stats['atDestination'].toString()),
                  _buildReportRow('Delivered', stats['delivered'].toString()),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Products by Type
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Products by Type',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Divider(height: 24),
                  ...products
                      .map((p) => p.type)
                      .toSet()
                      .map((type) => _buildReportRow(
                            type,
                            products.where((p) => p.type == type).length.toString(),
                          )),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Recent Deliveries
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recent Deliveries',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const Divider(height: 24),
                  ...products
                      .where((p) => p.status == ProductStatus.delivered)
                      .map((p) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.check_circle, color: Colors.green),
                            title: Text(p.name),
                            subtitle: Text('PNR: ${p.pnr}'),
                            trailing: Text(
                              p.actualDelivery != null
                                  ? DateFormat('MMM dd, yyyy').format(p.actualDelivery!)
                                  : 'N/A',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ))
                      .toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
