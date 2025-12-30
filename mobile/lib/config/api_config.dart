import 'dart:io';

class ApiConfig {
  // IP komputer Anda di jaringan lokal
  static const String _localIp = "10.0.0.12";
  
  static String get baseUrl {
    // Android Emulator pakai 10.0.2.2
    // Physical device pakai IP lokal komputer
    if (Platform.isAndroid) {
      // Cek apakah ini emulator atau physical device
      // Untuk simplicity, pakai IP lokal yang bisa diakses keduanya
      return "http://$_localIp:8080/api";
    }
    // iOS, Web, Desktop pakai localhost
    return "http://localhost:8080/api";
  }
  
  static String get uploadsUrl => baseUrl.replaceAll('/api', '/uploads');
}
