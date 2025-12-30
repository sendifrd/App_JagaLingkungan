import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import '../config/api_config.dart';

class ReportProvider with ChangeNotifier {
  final String baseUrl = ApiConfig.baseUrl;
  List<Report> _reports = [];

  List<Report> get reports => _reports;

  Future<void> fetchReports(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/reports'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        _reports = data.map((json) => Report.fromJson(json)).toList();
        notifyListeners();
      }
    } catch (e) {
      print(e);
    }
  }

  Future<bool> createReport(String token, String title, String description,
      String category, String location, {String? imageUrl, double? latitude, double? longitude}) async {
    try {
      final Map<String, dynamic> body = {
        'title': title,
        'description': description,
        'category': category,
        'location_address': location,
      };
      if (imageUrl != null) body['image_url'] = imageUrl;
      if (latitude != null) body['latitude'] = latitude;
      if (longitude != null) body['longitude'] = longitude;
      
      final response = await http.post(
        Uri.parse('$baseUrl/reports'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        await fetchReports(token); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      print(e);
      return false;
    }
  }

  // Upload file
  Future<String?> uploadFile(String token, File file) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/upload'));
      request.headers['Authorization'] = 'Bearer $token';
      request.files.add(await http.MultipartFile.fromPath('file', file.path));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Backend returns: {"url": "/uploads/filename.jpg"}
        // Construct absolute URL using baseUrl domain
        final rootUrl = baseUrl.replaceAll('/api', '');
        return '$rootUrl${data['url']}';
      }
      return null;
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Assign task to officer (change status to "Diproses")
  Future<bool> assignTask(String token, int reportId) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/reports/$reportId/status'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'status': 'Diproses',
        }),
      );
      if (response.statusCode == 200) {
        await fetchReports(token); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      print('Error assigning task: $e');
      return false;
    }
  }

  // Update task status with progress, feedback, and evidence
  Future<bool> updateTaskStatus(
    String token,
    int reportId, {
    required String status,
    int? progress,
    String? feedback,
    String? evidenceImage,
  }) async {
    try {
      final Map<String, dynamic> body = {
        'status': status,
      };

      if (progress != null) {
        body['progress'] = progress;
      }
      if (feedback != null && feedback.isNotEmpty) {
        body['feedback'] = feedback;
      }
      if (evidenceImage != null && evidenceImage.isNotEmpty) {
        body['evidence_image'] = evidenceImage;
      }

      final response = await http.put(
        Uri.parse('$baseUrl/reports/$reportId/status'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        await fetchReports(token); // Refresh list
        return true;
      }
      return false;
    } catch (e) {
      print('Error updating task status: $e');
      return false;
    }
  }
}
