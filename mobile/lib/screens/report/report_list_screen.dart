import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/report_provider.dart';
import '../../config/api_config.dart';
import '../../models/models.dart';
import '../../utils/navigation_helper.dart';

class ReportListScreen extends StatefulWidget {
  const ReportListScreen({super.key});

  @override
  State<ReportListScreen> createState() => _ReportListScreenState();
}

class _ReportListScreenState extends State<ReportListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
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
        leading: NavigationHelper.buildBackToHomeButton(context),
        title: const Text("Riwayat Laporan"),
        centerTitle: true,
        actions: [
          IconButton(
              icon: const Icon(Icons.tune), onPressed: () {}), // Filter icon
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: const Color(0xFF2E7D32),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF2E7D32),
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "Semua"),
            Tab(text: "Pending"),
            Tab(text: "Disetujui"),
            Tab(text: "Proses"),
            Tab(text: "Selesai"),
            Tab(text: "Ditolak"),
          ],
        ),
      ),
      body: Consumer<ReportProvider>(
        builder: (context, provider, child) {
          final reports = provider.reports;

          return TabBarView(
            controller: _tabController,
            children: [
              _buildList(reports, null), // Semua
              _buildList(reports, "Pending"), // Pending
              _buildList(reports, "Approved"), // Disetujui
              _buildList(reports, "Diproses"), // Proses
              _buildList(reports, "Selesai"), // Selesai
              _buildList(reports, "Ditolak"), // Ditolak
            ],
          );
        },
      ),
    );
  }

  Widget _buildList(List<Report> allReports, String? filterStatus) {
    final filtered = filterStatus == null
        ? allReports
        : allReports.where((r) => r.status == filterStatus).toList();

    if (filtered.isEmpty) {
      return const Center(child: Text("Belum ada laporan"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final r = filtered[index];
        // Format date
        String dateStr = "-";
        if (r.createdAt != null) {
          dateStr = "${r.createdAt!.day}/${r.createdAt!.month}/${r.createdAt!.year}";
        }
        
        return InkWell(
          onTap: () => _showReportDetail(context, r),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // Thumbnail
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[300],
                    image: r.imageUrl != null && r.imageUrl!.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(r.imageUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: r.imageUrl == null || r.imageUrl!.isEmpty
                      ? Icon(Icons.image_not_supported, color: Colors.grey[600])
                      : null,
                ),
                const SizedBox(width: 15),
                // Content
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 5),
                    Text(dateStr,
                        style: TextStyle(
                            color: Colors.grey[600], fontSize: 13)),
                  ],
                )),
                // Badge
                _buildStatusBadge(r.status),
                const SizedBox(width: 8),
                Icon(Icons.chevron_right, color: Colors.grey[400]),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showReportDetail(BuildContext context, Report r) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                // Title & Status
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        r.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    _buildStatusBadge(r.status),
                  ],
                ),
                const SizedBox(height: 16),
                // Category
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    r.category,
                    style: const TextStyle(
                      color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Image
                if (r.imageUrl != null && r.imageUrl!.isNotEmpty) ...[
                  const Text("Foto", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(r.imageUrl!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],

                // Description
                const Text("Deskripsi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Text(r.description, style: TextStyle(color: Colors.grey[700])),
                const SizedBox(height: 20),
                // Location
                const Text("Lokasi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.grey[600], size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(r.locationAddress, style: TextStyle(color: Colors.grey[700]))),
                  ],
                ),
                if (r.progress > 0) ...[
                  const SizedBox(height: 20),
                  const Text("Progress", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: r.progress / 100,
                    backgroundColor: Colors.grey[200],
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                  ),
                  const SizedBox(height: 4),
                  Text("${r.progress}%", style: TextStyle(color: Colors.grey[600])),
                ],
                
                // Evidence Image
                if (r.evidenceImage != null && r.evidenceImage!.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text("Bukti Pengerjaan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(r.evidenceImage!.startsWith('http') 
                            ? r.evidenceImage! 
                            : '${ApiConfig.baseUrl.replaceAll('/api', '')}${r.evidenceImage}'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],

                if (r.feedback != null && r.feedback!.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text("Feedback Petugas", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(r.feedback!, style: TextStyle(color: Colors.blue[800])),
                  ),
                ],
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text("Tutup"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bg;
    Color text;
    String label = status;

    switch (status) {
      case 'Pending':
        bg = Colors.amber.shade100;
        text = Colors.amber.shade800;
        label = "Pending";
        break;
      case 'Approved':
        bg = Colors.lightGreen.shade100;
        text = Colors.lightGreen.shade800;
        label = "Disetujui";
        break;
      case 'Diproses':
        bg = Colors.blue.shade100;
        text = Colors.blue.shade800;
        label = "Proses";
        break;
      case 'Selesai':
        bg = Colors.green.shade100;
        text = Colors.green.shade800;
        label = "Selesai";
        break;
      case 'Ditolak':
        bg = Colors.red.shade100;
        text = Colors.red.shade800;
        label = "Ditolak";
        break;
      default:
        bg = Colors.grey.shade100;
        text = Colors.grey.shade800;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: TextStyle(
              color: text, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }
}
