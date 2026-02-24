# Logis-E1 - Electrical Logistics Management System

A comprehensive Flutter mobile application for managing logistics of electrical goods transported between regional warehouses. The app features PNR-based tracking, role-based access control, real-time status updates, and detailed movement history.

## 🚀 Features

### User Authentication & Roles
- ✅ Secure login system with role-based access control
- ✅ Three user roles: **Admin**, **Staff**, and **Viewer**
- ✅ Session management using SharedPreferences
- ✅ Auto-login functionality

### Admin Dashboard
- ✅ Overview statistics (Total products, In Transit, Delivered, etc.)
- ✅ Add, edit, and delete products
- ✅ Automatic PNR number generation
- ✅ View and manage all products
- ✅ Generate reports by product type and status
- ✅ Access to all warehouses information

### User Features
- ✅ Search products by PNR, name, or type
- ✅ View detailed product information
- ✅ Track product location and status
- ✅ View movement history timeline
- ✅ Real-time status updates
- ✅ Push notifications for status changes

### Product Management
- ✅ Unique PNR number for each product
- ✅ Product details (name, type, quantity, weight, description)
- ✅ Source and destination warehouse assignment
- ✅ Multiple status tracking (At Source, In Transit, At Destination, Delivered)
- ✅ Dispatch and delivery date tracking
- ✅ Movement history with timestamps

### Warehouses
- ✅ Complete warehouse information
- ✅ Location details with coordinates
- ✅ Contact information
- ✅ View all regional warehouses

## 📋 Demo Credentials

### Admin Access
- **Username:** prakash
- **Password:** admin123
- **Permissions:** Full access - can add, edit, delete products and view all reports

### Staff Access
- **Username:** staff1
- **Password:** staff123
- **Permissions:** Can manage products and view reports

### Viewer Access
- **Username:** viewer1
- **Password:** viewer123
- **Permissions:** Read-only access to view products and tracking information

## 🛠️ Technologies Used

- **Flutter SDK** (3.0+)
- **Dart** (3.0+)
- **Provider** - State management
- **SharedPreferences** - Local storage
- **Flutter Local Notifications** - Push notifications
- **UUID** - Unique ID generation
- **Intl** - Date formatting

## 📱 Installation Guide

### Prerequisites
1. Install Flutter SDK (3.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Follow the installation guide for your operating system

2. Install an IDE:
   - VS Code with Flutter extension, or
   - Android Studio with Flutter plugin

3. Set up an emulator or connect a physical device

### Installation Steps

1. **Clone or extract the project**
   ```bash
   cd logis-e1
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Verify Flutter installation**
   ```bash
   flutter doctor
   ```
   Make sure all checkmarks are green (except optional ones)

4. **Run the app**
   ```bash
   flutter run
   ```

### Building APK (Android)
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Split APK by ABI (smaller file size)
flutter build apk --split-per-abi
```

APK will be available at: `build/app/outputs/flutter-apk/`

### Building for iOS
```bash
flutter build ios --release
```

## 📂 Project Structure

```
logis-e1/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/                   # Data models
│   │   ├── user.dart
│   │   ├── product.dart
│   │   ├── warehouse.dart
│   │   └── movement_history.dart
│   ├── providers/                # State management
│   │   ├── auth_provider.dart
│   │   ├── product_provider.dart
│   │   └── warehouse_provider.dart
│   ├── screens/                  # UI screens
│   │   ├── login_screen.dart
│   │   ├── home_screen.dart
│   │   ├── admin/
│   │   │   ├── admin_dashboard_screen.dart
│   │   │   ├── add_edit_product_screen.dart
│   │   │   ├── reports_screen.dart
│   │   │   └── warehouses_screen.dart
│   │   └── user/
│   │       ├── search_product_screen.dart
│   │       ├── all_products_screen.dart
│   │       └── product_detail_screen.dart
│   └── services/                 # Business logic
│       ├── mock_data_service.dart
│       └── notification_service.dart
├── pubspec.yaml                  # Dependencies
└── README.md                     # This file
```

## 🎯 Usage Guide

### For Admin/Staff Users:

1. **Login** with admin credentials (prakash/admin123)
2. **Dashboard** - View overview statistics
3. **Add Product**:
   - Click the floating action button (+)
   - Fill in product details
   - Select source and destination warehouses
   - PNR is auto-generated
   - Click "ADD PRODUCT"
4. **Edit Product**:
   - Navigate to Products tab
   - Tap on any product
   - Click edit icon in app bar
   - Update details and save
5. **View Reports**:
   - Go to Dashboard
   - Click "View Reports"
   - See statistics by type and status
6. **Delete Product**:
   - Open product details
   - Click delete icon
   - Confirm deletion

### For Viewer Users:

1. **Login** with viewer credentials (viewer1/viewer123)
2. **Search Products**:
   - Use the search bar
   - Enter PNR, product name, or type
   - Tap on any result to view details
3. **View All Products**:
   - Navigate to Products tab
   - Browse all products
   - Tap to see detailed information
4. **Track Product**:
   - Open product details
   - View current status and location
   - Check movement history timeline
5. **View Warehouses**:
   - Navigate to Warehouses tab
   - Expand any warehouse for full details

## 📊 Mock Data

The app comes pre-loaded with mock data:

- **5 Warehouses** across major Indian cities (Delhi, Mumbai, Bangalore, Chennai, Kolkata)
- **6 Products** with various statuses and types
- **3 Users** with different roles
- **Movement History** for select products showing transit journey

## 🔔 Notifications

The app supports push notifications for:
- New product added
- Product status updates
- Product deletion
- Delivery confirmations

## 🎨 UI/UX Features

- Material Design 3.0
- Responsive layouts
- Role-based navigation
- Color-coded status indicators
- Timeline view for movement history
- Pull-to-refresh functionality
- Search with real-time filtering
- Confirmation dialogs for critical actions

## 🚀 Future Enhancements (Backend Integration Ready)

The current version uses mock data. To integrate with a real backend:

1. **Replace MockDataService** with actual API calls
2. **Implement JWT authentication** in AuthProvider
3. **Add HTTP interceptors** for token management
4. **Connect to MongoDB/PostgreSQL** database
5. **Implement real-time updates** using WebSockets
6. **Add GPS tracking** for live location updates
7. **Integrate Google Maps** for visual tracking
8. **Add barcode/QR scanning** for PNR entry

## 🐛 Troubleshooting

### Common Issues:

1. **Dependencies error**
   ```bash
   flutter pub cache repair
   flutter clean
   flutter pub get
   ```

2. **Build errors**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

3. **Emulator not detected**
   - Make sure emulator is running
   - Check: `flutter devices`

4. **Notification issues**
   - Ensure app has notification permissions
   - Check device settings

## 📝 Notes

- This is a **mock data version** for demonstration and development
- All data is stored locally and resets on app restart
- No actual API calls are made in this version
- Perfect for testing UI/UX and feature flows

## 👨‍💻 Developer

**Developer Name:** Prakash Kumar
**App Name:** Logis-E1
**Version:** 1.0.0
**License:** MIT

## 📞 Support

For issues, questions, or contributions:
- Create an issue in the repository
- Contact: prakash.admin@logis-e1.com (mock email)

---

**Built with ❤️ using Flutter**
