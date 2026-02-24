import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/product_provider.dart';
import '../models/user.dart';
import 'admin/admin_dashboard_screen.dart';
import 'user/search_product_screen.dart';
import 'user/all_products_screen.dart';
import 'admin/warehouses_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userRole = authProvider.userRole;

    final List<Widget> screens = _getScreensForRole(userRole);
    final List<BottomNavigationBarItem> navItems = _getNavItemsForRole(userRole);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Logis-E1'),
        actions: [
          // User info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Chip(
                avatar: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    authProvider.currentUser?.fullName[0].toUpperCase() ?? 'U',
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                label: Text(
                  authProvider.currentUser?.fullName ?? 'User',
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Theme.of(context).primaryColor.withOpacity(0.3),
              ),
            ),
          ),
          // Logout button
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                await authProvider.logout();
              }
            },
          ),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: navItems,
      ),
    );
  }

  List<Widget> _getScreensForRole(UserRole? role) {
    switch (role) {
      case UserRole.admin:
        return const [
          AdminDashboardScreen(),
          AllProductsScreen(),
          SearchProductScreen(),
          WarehousesScreen(),
        ];
      case UserRole.staff:
        return const [
          AdminDashboardScreen(),
          AllProductsScreen(),
          SearchProductScreen(),
          WarehousesScreen(),
        ];
      case UserRole.viewer:
      default:
        return const [
          SearchProductScreen(),
          AllProductsScreen(),
          WarehousesScreen(),
        ];
    }
  }

  List<BottomNavigationBarItem> _getNavItemsForRole(UserRole? role) {
    switch (role) {
      case UserRole.admin:
      case UserRole.staff:
        return const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.warehouse),
            label: 'Warehouses',
          ),
        ];
      case UserRole.viewer:
      default:
        return const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.warehouse),
            label: 'Warehouses',
          ),
        ];
    }
  }
}
