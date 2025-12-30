import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/models.dart';

class AuthProvider with ChangeNotifier {
  // Use 10.0.2.2 for Android emulator to access localhost
  // Use localhost for iOS simulator or Web
  // Ideally this is configurable. Assuming Android Emulator for now -> 10.0.2.2
  // Or assuming iOS Simulator -> localhost
  // Let's use localhost:8080 and ask user to use appropriate one or 'flutter run -d chrome' which works with localhost
  final String baseUrl = "http://localhost:8080/api";

  String? _token;
  User? _user;

  bool get isAuthenticated => _token != null;
  User? get user => _user;
  String? get token => _token;

  Future<bool> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _token = data['token'];
        _user = User(
            id: data['id'],
            name: data['name'],
            email: email,
            role: data['role']);

        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  Future<bool> register(
      String name, String email, String password, String phone) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'phone': phone
        }),
      );
      return response.statusCode == 200;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  Future<bool> updateProfile(String name, String phone) async {
    final url = Uri.parse('$baseUrl/users/profile');
    try {
      final response = await http.put(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token'
        },
        body: json.encode({'name': name, 'phone': phone}),
      );

      if (response.statusCode == 200) {
        if (_user != null) {
          _user!.name = name;
          _user!.phone = phone;
          notifyListeners();
        }
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Update Profile Error: $e");
      return false;
    }
  }

  void logout() {
    _token = null;
    _user = null;
    notifyListeners();
  }
}
