import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/warehouse_provider.dart';
import '../../models/warehouse.dart';

class WarehousesScreen extends StatelessWidget {
  const WarehousesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final warehouseProvider = Provider.of<WarehouseProvider>(context);
    final warehouses = warehouseProvider.warehouses;

    return Scaffold(
      body: warehouses.isEmpty
          ? const Center(
              child: Text('No warehouses found'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: warehouses.length,
              itemBuilder: (context, index) {
                final warehouse = warehouses[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ExpansionTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.warehouse,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    title: Text(
                      warehouse.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${warehouse.city}, ${warehouse.state}'),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoRow(
                              Icons.location_on,
                              'Address',
                              warehouse.address,
                            ),
                            const SizedBox(height: 8),
                            _buildInfoRow(
                              Icons.pin_drop,
                              'PIN Code',
                              warehouse.pincode,
                            ),
                            const SizedBox(height: 8),
                            _buildInfoRow(
                              Icons.person,
                              'Contact Person',
                              warehouse.contactPerson,
                            ),
                            const SizedBox(height: 8),
                            _buildInfoRow(
                              Icons.phone,
                              'Contact Number',
                              warehouse.contactNumber,
                            ),
                            const SizedBox(height: 8),
                            _buildInfoRow(
                              Icons.map,
                              'Coordinates',
                              '${warehouse.latitude.toStringAsFixed(4)}, ${warehouse.longitude.toStringAsFixed(4)}',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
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
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
