class MovementHistory {
  final String id;
  final String productId;
  final String pnr;
  final String location;
  final DateTime timestamp;
  final String status;
  final String? remarks;
  final double? latitude;
  final double? longitude;

  MovementHistory({
    required this.id,
    required this.productId,
    required this.pnr,
    required this.location,
    required this.timestamp,
    required this.status,
    this.remarks,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'pnr': pnr,
      'location': location,
      'timestamp': timestamp.toIso8601String(),
      'status': status,
      'remarks': remarks,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory MovementHistory.fromJson(Map<String, dynamic> json) {
    return MovementHistory(
      id: json['id'],
      productId: json['productId'],
      pnr: json['pnr'],
      location: json['location'],
      timestamp: DateTime.parse(json['timestamp']),
      status: json['status'],
      remarks: json['remarks'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
