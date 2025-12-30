import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/report_provider.dart';
import '../../models/models.dart';
import 'update_task_status_screen.dart';

class InProgressTasksScreen extends StatefulWidget {
  const InProgressTasksScreen({super.key});

  @override
  State<InProgressTasksScreen> createState() => _InProgressTasksScreenState();
}

class _InProgressTasksScreenState extends State<InProgressTasksScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = Provider.of<AuthProvider>(context, listen: false).token;
      if (token != null) {
        Provider.of<ReportProvider>(context, listen: false).fetchReports(token);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tugas Sedang Dikerjakan",
          style: TextStyle(
              color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<ReportProvider>(
        builder: (context, provider, child) {
          final reports = provider.reports;
          final inProgressReports =
              reports.where((r) => r.status == "Diproses").toList();

          if (inProgressReports.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.work_outline, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    "Belum ada tugas yang sedang dikerjakan",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: inProgressReports.length,
            itemBuilder: (context, index) {
              final report = inProgressReports[index];
              return _buildTaskCard(report);
            },
          );
        },
      ),
    );
  }

  Widget _buildTaskCard(Report report) {
    String emoji = _getEmoji(report.title);
    String category = _getCategory(report.title);

    // Build image URL
    String? imageUrl;
    if (report.imageUrl != null && report.imageUrl!.isNotEmpty) {
      if (report.imageUrl!.startsWith('http')) {
        imageUrl = report.imageUrl;
      } else {
        imageUrl = 'http://localhost:8080${report.imageUrl}';
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.work, size: 14, color: Colors.blue),
                    const SizedBox(width: 4),
                    const Text(
                      "Sedang Dikerjakan",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(emoji, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 4),
                    Text(
                      category,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Tampilkan foto laporan jika ada
          if (imageUrl != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 150,
                    color: Colors.grey[200],
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image,
                            size: 40, color: Colors.grey[400]),
                        const SizedBox(height: 8),
                        Text(
                          'Gagal memuat gambar',
                          style:
                              TextStyle(color: Colors.grey[600], fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
          ],

          Text(
            report.title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (report.description.isNotEmpty)
            Text(
              report.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  report.locationAddress,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        UpdateTaskStatusScreen(report: report),
                  ),
                );
                
                if (result == true) {
                  // Refresh reports
                  if (context.mounted) {
                     final token = Provider.of<AuthProvider>(context, listen: false).token;
                     if (token != null) {
                       Provider.of<ReportProvider>(context, listen: false).fetchReports(token);
                     }
                  }
                }
              },
              icon: const Icon(Icons.edit, size: 18),
              label: const Text("Update Status"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getEmoji(String title) {
    if (title.toLowerCase().contains("sampah")) return "🗑️";
    if (title.toLowerCase().contains("banjir") ||
        title.toLowerCase().contains("air")) return "🌊";
    if (title.toLowerCase().contains("cat") ||
        title.toLowerCase().contains("coretan") ||
        title.toLowerCase().contains("vandal")) return "🎨";
    if (title.toLowerCase().contains("jalan") ||
        title.toLowerCase().contains("lubang")) return "🚧";
    return "📋";
  }

  String _getCategory(String title) {
    if (title.toLowerCase().contains("sampah")) return "Sampah";
    if (title.toLowerCase().contains("banjir") ||
        title.toLowerCase().contains("air")) return "Banjir";
    if (title.toLowerCase().contains("cat") ||
        title.toLowerCase().contains("coretan") ||
        title.toLowerCase().contains("vandal")) return "Vandalisme";
    if (title.toLowerCase().contains("jalan") ||
        title.toLowerCase().contains("lubang")) return "Infrastruktur";
    return "Umum";
  }
}
