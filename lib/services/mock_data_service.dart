import '../models/user.dart';
import '../models/product.dart';
import '../models/warehouse.dart';
import '../models/movement_history.dart';

class MockDataService {
  // Mock Users
  static List<User> getMockUsers() {
    return [
      User(
        id: '1',
        username: 'prakash',
        password: 'admin123',
        fullName: 'Jhothi Prakash',
        role: UserRole.admin,
        email: 'prakash.admin@logis-e1.com',
      ),
      User(
        id: '2',
        username: 'staff1',
        password: 'staff123',
        fullName: 'KAVIN KRISHNA',
        role: UserRole.staff,
        email: 'rajesh.staff@logis-e1.com',
      ),
      User(
        id: '3',
        username: 'viewer1',
        password: 'viewer123',
        fullName: 'GOKULL N.T',
        role: UserRole.viewer,
        email: 'amit.viewer@logis-e1.com',
      ),
    ];
  }

  // Mock Warehouses
  static List<Warehouse> getMockWarehouses() {
    return [
      Warehouse(
        id: 'WH001',
        name: 'Delhi Central Warehouse',
        address: 'Sector 18, Rohini',
        city: 'New Delhi',
        state: 'Delhi',
        pincode: '110085',
        latitude: 28.7041,
        longitude: 77.1025,
        contactPerson: 'Vikram Singh',
        contactNumber: '+91-9876543210',
      ),
      Warehouse(
        id: 'WH002',
        name: 'Mumbai Port Warehouse',
        address: 'Near Mumbai Port, Mazgaon',
        city: 'Mumbai',
        state: 'Maharashtra',
        pincode: '400010',
        latitude: 18.9692,
        longitude: 72.8317,
        contactPerson: 'Suresh Iyer',
        contactNumber: '+91-9876543211',
      ),
      Warehouse(
        id: 'WH003',
        name: 'Bangalore Tech Hub',
        address: 'Electronic City Phase 1',
        city: 'Bangalore',
        state: 'Karnataka',
        pincode: '560100',
        latitude: 12.8456,
        longitude: 77.6603,
        contactPerson: 'Ramesh Gowda',
        contactNumber: '+91-9876543212',
      ),
      Warehouse(
        id: 'WH004',
        name: 'Chennai Regional Center',
        address: 'Ambattur Industrial Estate',
        city: 'Chennai',
        state: 'Tamil Nadu',
        pincode: '600058',
        latitude: 13.1067,
        longitude: 80.1619,
        contactPerson: 'Kumar Raj',
        contactNumber: '+91-9876543213',
      ),
      Warehouse(
        id: 'WH005',
        name: 'Kolkata East Warehouse',
        address: 'Salt Lake Sector V',
        city: 'Kolkata',
        state: 'West Bengal',
        pincode: '700091',
        latitude: 22.5726,
        longitude: 88.3639,
        contactPerson: 'Debasis Roy',
        contactNumber: '+91-9876543214',
      ),
    ];
  }

  // Mock Products
  static List<Product> getMockProducts() {
    final now = DateTime.now();
    return [
      Product(
        id: 'P001',
        pnr: 'PNR2025001',
        name: 'Industrial LED Panels',
        type: 'Lighting Equipment',
        quantity: 500,
        sourceWarehouseId: 'WH001',
        destinationWarehouseId: 'WH002',
        status: ProductStatus.inTransit,
        dispatchDate: now.subtract(const Duration(days: 2)),
        estimatedDelivery: now.add(const Duration(days: 1)),
        description: 'High-efficiency LED panel lights for industrial use',
        weight: 250.0,
        currentLocation: 'Near Jaipur, NH-48',
      ),
      Product(
        id: 'P002',
        pnr: 'PNR2025002',
        name: 'Circuit Breakers 100A',
        type: 'Safety Equipment',
        quantity: 200,
        sourceWarehouseId: 'WH003',
        destinationWarehouseId: 'WH004',
        status: ProductStatus.atSource,
        dispatchDate: now,
        estimatedDelivery: now.add(const Duration(days: 3)),
        description: 'Industrial grade circuit breakers',
        weight: 180.0,
        currentLocation: 'Bangalore Tech Hub',
      ),
      Product(
        id: 'P003',
        pnr: 'PNR2025003',
        name: 'Power Transformers 11KV',
        type: 'Transformers',
        quantity: 10,
        sourceWarehouseId: 'WH002',
        destinationWarehouseId: 'WH005',
        status: ProductStatus.delivered,
        dispatchDate: now.subtract(const Duration(days: 7)),
        estimatedDelivery: now.subtract(const Duration(days: 2)),
        actualDelivery: now.subtract(const Duration(days: 1)),
        description: 'Step-down transformers for industrial applications',
        weight: 1500.0,
        currentLocation: 'Kolkata East Warehouse',
      ),
      Product(
        id: 'P004',
        pnr: 'PNR2025004',
        name: 'Electrical Cables 1000m',
        type: 'Cables & Wires',
        quantity: 50,
        sourceWarehouseId: 'WH001',
        destinationWarehouseId: 'WH003',
        status: ProductStatus.inTransit,
        dispatchDate: now.subtract(const Duration(days: 1)),
        estimatedDelivery: now.add(const Duration(days: 2)),
        description: 'Heavy duty copper cables for power distribution',
        weight: 800.0,
        currentLocation: 'Near Pune, NH-48',
      ),
      Product(
        id: 'P005',
        pnr: 'PNR2025005',
        name: 'Motor Control Panels',
        type: 'Control Systems',
        quantity: 25,
        sourceWarehouseId: 'WH004',
        destinationWarehouseId: 'WH001',
        status: ProductStatus.atDestination,
        dispatchDate: now.subtract(const Duration(days: 4)),
        estimatedDelivery: now.subtract(const Duration(hours: 12)),
        description: 'Automated motor control panels with PLC integration',
        weight: 350.0,
        currentLocation: 'Delhi Central Warehouse',
      ),
      Product(
        id: 'P006',
        pnr: 'PNR2025006',
        name: 'Solar Inverters 10KW',
        type: 'Renewable Energy',
        quantity: 100,
        sourceWarehouseId: 'WH005',
        destinationWarehouseId: 'WH002',
        status: ProductStatus.inTransit,
        dispatchDate: now.subtract(const Duration(hours: 18)),
        estimatedDelivery: now.add(const Duration(days: 4)),
        description: 'Grid-tied solar inverters with MPPT',
        weight: 450.0,
        currentLocation: 'Near Bhubaneswar, NH-16',
      ),
    ];
  }

  // Mock Movement History
  static List<MovementHistory> getMockMovementHistory(String productId) {
    final now = DateTime.now();
    final histories = <String, List<MovementHistory>>{
      'P001': [
        MovementHistory(
          id: 'MH001',
          productId: 'P001',
          pnr: 'PNR2025001',
          location: 'Delhi Central Warehouse',
          timestamp: now.subtract(const Duration(days: 2)),
          status: 'Dispatched',
          remarks: 'Product dispatched from source warehouse',
          latitude: 28.7041,
          longitude: 77.1025,
        ),
        MovementHistory(
          id: 'MH002',
          productId: 'P001',
          pnr: 'PNR2025001',
          location: 'Gurgaon Transit Hub',
          timestamp: now.subtract(const Duration(days: 2, hours: 6)),
          status: 'In Transit',
          remarks: 'Arrived at transit hub',
          latitude: 28.4595,
          longitude: 77.0266,
        ),
        MovementHistory(
          id: 'MH003',
          productId: 'P001',
          pnr: 'PNR2025001',
          location: 'Near Jaipur, NH-48',
          timestamp: now.subtract(const Duration(days: 1)),
          status: 'In Transit',
          remarks: 'Passing through Jaipur checkpoint',
          latitude: 26.9124,
          longitude: 75.7873,
        ),
      ],
      'P003': [
        MovementHistory(
          id: 'MH007',
          productId: 'P003',
          pnr: 'PNR2025003',
          location: 'Mumbai Port Warehouse',
          timestamp: now.subtract(const Duration(days: 7)),
          status: 'Dispatched',
          remarks: 'Product dispatched from Mumbai',
          latitude: 18.9692,
          longitude: 72.8317,
        ),
        MovementHistory(
          id: 'MH008',
          productId: 'P003',
          pnr: 'PNR2025003',
          location: 'Nagpur Transit Center',
          timestamp: now.subtract(const Duration(days: 5)),
          status: 'In Transit',
          remarks: 'Arrived at central transit point',
          latitude: 21.1458,
          longitude: 79.0882,
        ),
        MovementHistory(
          id: 'MH009',
          productId: 'P003',
          pnr: 'PNR2025003',
          location: 'Raipur Distribution Hub',
          timestamp: now.subtract(const Duration(days: 3)),
          status: 'In Transit',
          remarks: 'Processing at distribution hub',
          latitude: 21.2514,
          longitude: 81.6296,
        ),
        MovementHistory(
          id: 'MH010',
          productId: 'P003',
          pnr: 'PNR2025003',
          location: 'Kolkata East Warehouse',
          timestamp: now.subtract(const Duration(days: 1)),
          status: 'Delivered',
          remarks: 'Successfully delivered to destination',
          latitude: 22.5726,
          longitude: 88.3639,
        ),
      ],
    };

    return histories[productId] ?? [];
  }

  // Generate unique PNR
  static String generatePNR() {
    final now = DateTime.now();
    final year = now.year;
    final timestamp = now.millisecondsSinceEpoch % 100000;
    return 'PNR$year$timestamp';
  }
}
