import 'package:flutter/foundation.dart';
import '../models/warehouse.dart';
import '../services/mock_data_service.dart';

class WarehouseProvider with ChangeNotifier {
  List<Warehouse> _warehouses = [];

  List<Warehouse> get warehouses => [..._warehouses];

  WarehouseProvider() {
    loadWarehouses();
  }

  void loadWarehouses() {
    _warehouses = MockDataService.getMockWarehouses();
    notifyListeners();
  }

  Warehouse? getWarehouseById(String id) {
    try {
      return _warehouses.firstWhere((w) => w.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Warehouse> searchWarehouses(String query) {
    final lowerQuery = query.toLowerCase();
    return _warehouses.where((w) {
      return w.name.toLowerCase().contains(lowerQuery) ||
          w.city.toLowerCase().contains(lowerQuery) ||
          w.state.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}
