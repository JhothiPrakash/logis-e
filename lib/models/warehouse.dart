class Warehouse {
  final String id;
  final String name;
  final String address;
  final String city;
  final String state;
  final String pincode;
  final double latitude;
  final double longitude;
  final String contactPerson;
  final String contactNumber;

  Warehouse({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    required this.contactPerson,
    required this.contactNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
      'latitude': latitude,
      'longitude': longitude,
      'contactPerson': contactPerson,
      'contactNumber': contactNumber,
    };
  }

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      pincode: json['pincode'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      contactPerson: json['contactPerson'],
      contactNumber: json['contactNumber'],
    );
  }
}
