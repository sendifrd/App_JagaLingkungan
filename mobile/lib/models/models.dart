class User {
  final int id;
  String name;
  final String email;
  final String role;
  String? phone;

  User(
      {required this.id,
      required this.name,
      required this.email,
      required this.role,
      this.phone});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['ID'] ?? json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? 'citizen',
      phone: json['phone'],
    );
  }
}

class Report {
  final int id;
  final String title;
  final String description;
  final String locationAddress;
  final double? latitude;
  final double? longitude;
  final String category;
  final String status;
  final int progress;
  final String? feedback;
  final String? imageUrl;
  final String? evidenceImage;
  final User? user;
  final User? officer;
  final DateTime? createdAt;

  Report({
    required this.id,
    required this.title,
    required this.description,
    required this.locationAddress,
    this.latitude,
    this.longitude,
    required this.category,
    required this.status,
    this.progress = 0,
    this.feedback,
    this.imageUrl,
    this.evidenceImage,
    this.user,
    this.officer,
    this.createdAt,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    DateTime? parsedDate;
    if (json['CreatedAt'] != null) {
      try {
        parsedDate = DateTime.parse(json['CreatedAt']);
      } catch (_) {}
    }
    
    return Report(
      id: json['ID'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      locationAddress: json['location_address'] ?? 'Unknown',
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      category: json['category'] ?? 'General',
      status: json['status'] ?? 'Pending',
      progress: json['progress'] ?? 0,
      feedback: json['feedback'],
      imageUrl: json['image_url'],
      evidenceImage: json['evidence_image'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      officer: json['officer'] != null ? User.fromJson(json['officer']) : null,
      createdAt: parsedDate,
    );
  }
}
