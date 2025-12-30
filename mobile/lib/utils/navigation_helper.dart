import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../screens/citizen/home_screen.dart';
import '../screens/officer/officer_home_screen.dart';
import '../screens/admin/admin_home_screen.dart';

class NavigationHelper {
  /// Navigate to home screen based on user role
  static void navigateToHome(BuildContext context, {bool replace = false}) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final role = authProvider.user?.role;

    Widget homeScreen;
    switch (role) {
      case 'admin':
        homeScreen = const AdminHomeScreen();
        break;
      case 'officer':
        homeScreen = const OfficerHomeScreen();
        break;
      case 'citizen':
      default:
        homeScreen = const HomeScreen();
        break;
    }

    if (replace) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => homeScreen),
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => homeScreen),
        (route) => false, // Remove all previous routes
      );
    }
  }

  /// Pop to home screen based on user role
  /// This will pop all routes until reaching home
  static void popToHome(BuildContext context) {
    // Pop until we reach the home screen
    Navigator.popUntil(context, (route) {
      // Check if current route is a home screen
      if (route.settings.name == '/home' ||
          route.settings.name == '/officer-home' ||
          route.settings.name == '/admin-home') {
        return true;
      }

      // If no named route, check if it's the first route
      return route.isFirst;
    });
  }

  /// Custom back button that goes to home instead of previous screen
  static Widget buildBackToHomeButton(BuildContext context, {Color? color}) {
    return IconButton(
      icon: Icon(Icons.arrow_back_ios_new, size: 20, color: color),
      onPressed: () => popToHome(context),
    );
  }

  /// Get home route name based on role
  static String getHomeRouteName(String? role) {
    switch (role) {
      case 'admin':
        return '/admin-home';
      case 'officer':
        return '/officer-home';
      case 'citizen':
      default:
        return '/home';
    }
  }
}
