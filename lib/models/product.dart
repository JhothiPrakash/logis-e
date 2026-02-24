enum ProductStatus {
  atSource,
  inTransit,
  atDestination,
  delivered,
}

class Product {
  final String id;
  final String pnr;
  final String name;
  final String type;
  final int quantity;
  final String sourceWarehouseId;
  final String destinationWarehouseId;
  final ProductStatus status;
  final DateTime dispatchDate;
  final DateTime? estimatedDelivery;
  final DateTime? actualDelivery;
  final String description;
  final double weight;
  final String currentLocation;

  Product({
    required this.id,
    required this.pnr,
    required this.name,
    required this.type,
    required this.quantity,
    required this.sourceWarehouseId,
    required this.destinationWarehouseId,
    required this.status,
    required this.dispatchDate,
    this.estimatedDelivery,
    this.actualDelivery,
    required this.description,
    required this.weight,
    required this.currentLocation,
  });

  Product copyWith({
    String? id,
    String? pnr,
    String? name,
    String? type,
    int? quantity,
    String? sourceWarehouseId,
    String? destinationWarehouseId,
    ProductStatus? status,
    DateTime? dispatchDate,
    DateTime? estimatedDelivery,
    DateTime? actualDelivery,
    String? description,
    double? weight,
    String? currentLocation,
  }) {
    return Product(
      id: id ?? this.id,
      pnr: pnr ?? this.pnr,
      name: name ?? this.name,
      type: type ?? this.type,
      quantity: quantity ?? this.quantity,
      sourceWarehouseId: sourceWarehouseId ?? this.sourceWarehouseId,
      destinationWarehouseId: destinationWarehouseId ?? this.destinationWarehouseId,
      status: status ?? this.status,
      dispatchDate: dispatchDate ?? this.dispatchDate,
      estimatedDelivery: estimatedDelivery ?? this.estimatedDelivery,
      actualDelivery: actualDelivery ?? this.actualDelivery,
      description: description ?? this.description,
      weight: weight ?? this.weight,
      currentLocation: currentLocation ?? this.currentLocation,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pnr': pnr,
      'name': name,
      'type': type,
      'quantity': quantity,
      'sourceWarehouseId': sourceWarehouseId,
      'destinationWarehouseId': destinationWarehouseId,
      'status': status.toString().split('.').last,
      'dispatchDate': dispatchDate.toIso8601String(),
      'estimatedDelivery': estimatedDelivery?.toIso8601String(),
      'actualDelivery': actualDelivery?.toIso8601String(),
      'description': description,
      'weight': weight,
      'currentLocation': currentLocation,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      pnr: json['pnr'],
      name: json['name'],
      type: json['type'],
      quantity: json['quantity'],
      sourceWarehouseId: json['sourceWarehouseId'],
      destinationWarehouseId: json['destinationWarehouseId'],
      status: ProductStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      dispatchDate: DateTime.parse(json['dispatchDate']),
      estimatedDelivery: json['estimatedDelivery'] != null
          ? DateTime.parse(json['estimatedDelivery'])
          : null,
      actualDelivery: json['actualDelivery'] != null
          ? DateTime.parse(json['actualDelivery'])
          : null,
      description: json['description'],
      weight: json['weight'],
      currentLocation: json['currentLocation'],
    );
  }
}
