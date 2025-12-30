import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import '../config/api_config.dart';

import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  final String baseUrl = ApiConfig.baseUrl;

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
            role: data['role'],
            phone: data['phone']);

        await _saveToPrefs();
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
    final url = Uri.parse('$baseUrl/profile');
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
          await _saveToPrefs(); // Update stored user data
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

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    if (_token != null) {
      await prefs.setString('token', _token!);
    }
    if (_user != null) {
      final userData = json.encode({
        'id': _user!.id,
        'name': _user!.name,
        'email': _user!.email,
        'role': _user!.role,
        'phone': _user!.phone,
      });
      await prefs.setString('userData', userData);
    }
  }

  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey('token')) return false;

    _token = prefs.getString('token');
    final userDataString = prefs.getString('userData');
    if (userDataString != null) {
      final userData = json.decode(userDataString);
      _user = User(
        id: userData['id'],
        name: userData['name'],
        email: userData['email'],
        role: userData['role'],
        phone: userData['phone'],
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}
