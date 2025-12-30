import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/report_provider.dart';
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
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              // Thumbnail
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[300],
                  image: const DecorationImage(
                    image: NetworkImage(
                        "https://placehold.co/100x100/png?text=Img"),
                    fit: BoxFit.cover,
                  ),
                ),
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
                  Text("24 Oct 2025",
                      style: TextStyle(
                          color: Colors.grey[600], fontSize: 13)), // Mock date
                ],
              )),
              // Badge
              _buildStatusBadge(r.status),
            ],
          ),
        );
      },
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
