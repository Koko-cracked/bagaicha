import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'account_screen.dart';
import 'wishlist_screen.dart';
import 'order_screen.dart';
import 'package:bagaicha/models/carousel_images.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // List of all your screens
  final List<Widget> _screens = [
    HomeScreen(
      carouselImages: CarouselImages(),
      festiveProducts: [],
      saleProducts: [],
    ), // Your existing home screen
    AccountScreen(), // We'll create this
    WishlistScreen(), // We'll create this
    OrderScreen(), // We'll create this
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Show the current screen
      body: _screens[_currentIndex],

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed, // Important for more than 3 items
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            activeIcon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
