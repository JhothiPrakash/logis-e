import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/movement_history.dart';
import '../services/mock_data_service.dart';
import '../services/notification_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  Map<String, List<MovementHistory>> _movementHistories = {};

  List<Product> get products => [..._products];

  ProductProvider() {
    loadProducts();
  }

  void loadProducts() {
    _products = MockDataService.getMockProducts();
    // Load movement histories for all products
    for (var product in _products) {
      _movementHistories[product.id] =
          MockDataService.getMockMovementHistory(product.id);
    }
    notifyListeners();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  Product? getProductByPNR(String pnr) {
    try {
      return _products.firstWhere(
        (p) => p.pnr.toLowerCase() == pnr.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  List<MovementHistory> getMovementHistory(String productId) {
    return _movementHistories[productId] ?? [];
  }

  // Filter products by status
  List<Product> getProductsByStatus(ProductStatus status) {
    return _products.where((p) => p.status == status).toList();
  }

  // Search products
  List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return _products.where((p) {
      return p.pnr.toLowerCase().contains(lowerQuery) ||
          p.name.toLowerCase().contains(lowerQuery) ||
          p.type.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  // Add new product
  Future<void> addProduct(Product product) async {
    _products.add(product);
    _movementHistories[product.id] = [];
    
    // Add initial movement history
    final initialHistory = MovementHistory(
      id: 'MH${DateTime.now().millisecondsSinceEpoch}',
      productId: product.id,
      pnr: product.pnr,
      location: product.currentLocation,
      timestamp: product.dispatchDate,
      status: 'Created',
      remarks: 'Product added to system',
    );
    _movementHistories[product.id]!.add(initialHistory);
    
    notifyListeners();
    
    await NotificationService.showNotification(
      title: 'New Product Added',
      body: 'Product ${product.name} (${product.pnr}) has been added',
    );
  }

  // Update product
  Future<void> updateProduct(String id, Product updatedProduct) async {
    final index = _products.indexWhere((p) => p.id == id);
    if (index != -1) {
      final oldProduct = _products[index];
      _products[index] = updatedProduct;
      
      // Add movement history if status changed
      if (oldProduct.status != updatedProduct.status ||
          oldProduct.currentLocation != updatedProduct.currentLocation) {
        final history = MovementHistory(
          id: 'MH${DateTime.now().millisecondsSinceEpoch}',
          productId: updatedProduct.id,
          pnr: updatedProduct.pnr,
          location: updatedProduct.currentLocation,
          timestamp: DateTime.now(),
          status: updatedProduct.status.toString().split('.').last,
          remarks: 'Status updated',
        );
        _movementHistories[id]!.add(history);
        
        await NotificationService.showNotification(
          title: 'Product Status Updated',
          body: '${updatedProduct.name} is now ${updatedProduct.status.toString().split('.').last}',
        );
      }
      
      notifyListeners();
    }
  }

  // Delete product
  Future<void> deleteProduct(String id) async {
    final product = getProductById(id);
    _products.removeWhere((p) => p.id == id);
    _movementHistories.remove(id);
    notifyListeners();
    
    if (product != null) {
      await NotificationService.showNotification(
        title: 'Product Deleted',
        body: 'Product ${product.name} (${product.pnr}) has been removed',
      );
    }
  }

  // Add movement to history
  void addMovementHistory(String productId, MovementHistory history) {
    if (_movementHistories.containsKey(productId)) {
      _movementHistories[productId]!.add(history);
      notifyListeners();
    }
  }

  // Get statistics
  Map<String, int> getStatistics() {
    return {
      'total': _products.length,
      'atSource': _products.where((p) => p.status == ProductStatus.atSource).length,
      'inTransit': _products.where((p) => p.status == ProductStatus.inTransit).length,
      'atDestination': _products.where((p) => p.status == ProductStatus.atDestination).length,
      'delivered': _products.where((p) => p.status == ProductStatus.delivered).length,
    };
  }
}
