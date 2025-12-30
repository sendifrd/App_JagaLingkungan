import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/report_provider.dart';
import '../../models/models.dart';
import '../../utils/navigation_helper.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();
  final LatLng _jakartaCenter = const LatLng(-6.2088, 106.8456);

  bool _isLoading = true;
  List<Report> _reports = [];
  Set<String> _selectedCategories = {
    'Sampah',
    'Polusi',
    'Kerusakan',
    'Jalan Rusak'
  };

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  Future<void> _loadReports() async {
    setState(() => _isLoading = true);
    final token = Provider.of<AuthProvider>(context, listen: false).token;
    if (token != null) {
      await Provider.of<ReportProvider>(context, listen: false)
          .fetchReports(token);
      final reports =
          Provider.of<ReportProvider>(context, listen: false).reports;
      setState(() {
        _reports = reports;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'sampah':
        return Colors.orange;
      case 'polusi':
        return Colors.red;
      case 'kerusakan':
        return Colors.blue;
      case 'jalan rusak':
      case 'jalan berlubang':
      case 'jalan banjir':
        return Colors.brown;
      case 'banjir':
        return Colors.cyan;
      case 'pohon tumbang':
        return Colors.green.shade700;
      case 'vandalisme':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  List<Report> get _filteredReports {
    return _reports.where((report) {
      return _selectedCategories.contains(report.category);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: NavigationHelper.buildBackToHomeButton(context),
        title: const Text('Peta Persebaran Laporan'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadReports,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Map Section
                Expanded(
                  flex: 2,
                  child: Stack(
                    children: [
                      // Real Interactive Map
                      FlutterMap(
                        mapController: _mapController,
                        options: MapOptions(
                          initialCenter: _jakartaCenter,
                          initialZoom: 12.0,
                          minZoom: 10.0,
                          maxZoom: 18.0,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName: 'com.jagalingkungan.app',
                          ),
                          MarkerLayer(
                            markers: _filteredReports.map((report) {
                              // Parse coordinates from location_address or use default
                              LatLng position = _jakartaCenter;
                              try {
                                if (report.locationAddress.contains(',')) {
                                  final parts =
                                      report.locationAddress.split(',');
                                  if (parts.length >= 2) {
                                    final lat =
                                        double.tryParse(parts[0].trim());
                                    final lng =
                                        double.tryParse(parts[1].trim());
                                    if (lat != null && lng != null) {
                                      position = LatLng(lat, lng);
                                    }
                                  }
                                }
                              } catch (e) {
                                // Use default position if parsing fails
                              }

                              return Marker(
                                point: position,
                                width: 40,
                                height: 40,
                                child: GestureDetector(
                                  onTap: () =>
                                      _showReportDetail(context, report),
                                  child: Icon(
                                    Icons.location_on,
                                    color: _getCategoryColor(report.category),
                                    size: 40,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),

                      // Statistics Card
                      Positioned(
                        top: 16,
                        left: 16,
                        right: 16,
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildStatItem('Total',
                                    _reports.length.toString(), Colors.blue),
                                _buildStatItem(
                                    'Jalan',
                                    _reports
                                        .where((r) => r.category
                                            .toLowerCase()
                                            .contains('jalan'))
                                        .length
                                        .toString(),
                                    Colors.brown),
                                _buildStatItem(
                                    'Aktif',
                                    _filteredReports.length.toString(),
                                    Colors.green),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Legend
                      Positioned(
                        bottom: 20,
                        left: 20,
                        right: 20,
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Legenda',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _buildLegendItem(
                                    Icons.location_on, 'Sampah', Colors.orange),
                                const SizedBox(height: 8),
                                _buildLegendItem(
                                    Icons.location_on, 'Polusi', Colors.red),
                                const SizedBox(height: 8),
                                _buildLegendItem(Icons.location_on, 'Kerusakan',
                                    Colors.blue),
                                const SizedBox(height: 8),
                                _buildLegendItem(Icons.location_on,
                                    'Jalan Rusak', Colors.brown),
                                const SizedBox(height: 8),
                                _buildLegendItem(
                                    Icons.location_on, 'Lainnya', Colors.grey),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Filter Button
                      Positioned(
                        bottom: 200,
                        right: 20,
                        child: FloatingActionButton(
                          mini: true,
                          backgroundColor: Colors.white,
                          onPressed: () {
                            _showFilterDialog(context);
                          },
                          child: const Icon(Icons.filter_list,
                              color: Color(0xFF2E7D32)),
                        ),
                      ),

                      // My Location Button
                      Positioned(
                        bottom: 250,
                        right: 20,
                        child: FloatingActionButton(
                          mini: true,
                          backgroundColor: Colors.white,
                          onPressed: () {
                            _mapController.move(_jakartaCenter, 12.0);
                          },
                          child: const Icon(Icons.my_location,
                              color: Color(0xFF2E7D32)),
                        ),
                      ),
                    ],
                  ),
                ),

                // Riwayat Laporan Section
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      border: Border(
                        top: BorderSide(color: Colors.grey.shade300, width: 1),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Riwayat Laporan Selesai',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${_reports.where((r) => r.status == 'Selesai').length} Selesai',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green.shade800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: _buildCompletedReportsList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildCompletedReportsList() {
    final completedReports =
        _reports.where((r) => r.status == 'Selesai').toList();

    if (completedReports.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 8),
            Text(
              'Belum ada laporan selesai',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: completedReports.length,
      itemBuilder: (context, index) {
        final report = completedReports[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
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
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getCategoryColor(report.category).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.check_circle,
                color: Colors.green.shade700,
                size: 24,
              ),
            ),
            title: Text(
              report.title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 12, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        report.locationAddress,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: _getCategoryColor(report.category).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    report.category,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: _getCategoryColor(report.category),
                    ),
                  ),
                ),
              ],
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey[400],
            ),
            onTap: () => _showReportDetail(context, report),
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  void _showReportDetail(BuildContext context, Report report) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      color: _getCategoryColor(report.category),
                      size: 30,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        report.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDetailRow(Icons.category, 'Kategori', report.category),
                const SizedBox(height: 8),
                _buildDetailRow(
                    Icons.description, 'Deskripsi', report.description),
                const SizedBox(height: 8),
                _buildDetailRow(
                    Icons.location_city, 'Lokasi', report.locationAddress),
                const SizedBox(height: 8),
                _buildDetailRow(
                  Icons.info_outline,
                  'Status',
                  report.status.toString().split('.').last,
                ),
                const SizedBox(height: 8),
                _buildDetailRow(
                  Icons.person,
                  'Dilaporkan oleh',
                  report.user?.name ?? 'Unknown',
                ),
                if (report.category.toLowerCase().contains('jalan')) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.brown.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.brown.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning_amber, color: Colors.brown.shade700),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Laporan Kerusakan Jalan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.brown.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          // Open in maps app
                        },
                        icon: const Icon(Icons.directions),
                        label: const Text('Petunjuk Arah'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF2E7D32),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                        ),
                        child: const Text('Tutup'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Filter Kategori Laporan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CheckboxListTile(
                  title: const Text('Sampah'),
                  value: _selectedCategories.contains('Sampah'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Sampah');
                      } else {
                        _selectedCategories.remove('Sampah');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary: Icon(Icons.delete_outline, color: Colors.orange),
                ),
                CheckboxListTile(
                  title: const Text('Polusi'),
                  value: _selectedCategories.contains('Polusi'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Polusi');
                      } else {
                        _selectedCategories.remove('Polusi');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary: Icon(Icons.factory_outlined, color: Colors.red),
                ),
                CheckboxListTile(
                  title: const Text('Kerusakan'),
                  value: _selectedCategories.contains('Kerusakan'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Kerusakan');
                      } else {
                        _selectedCategories.remove('Kerusakan');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary: Icon(Icons.build_outlined, color: Colors.blue),
                ),
                CheckboxListTile(
                  title: const Text('Jalan Rusak'),
                  value: _selectedCategories.contains('Jalan Rusak'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Jalan Rusak');
                      } else {
                        _selectedCategories.remove('Jalan Rusak');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary: Icon(Icons.warning_amber, color: Colors.brown),
                ),
                CheckboxListTile(
                  title: const Text('Banjir'),
                  value: _selectedCategories.contains('Banjir'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Banjir');
                      } else {
                        _selectedCategories.remove('Banjir');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary: Icon(Icons.tsunami, color: Colors.cyan),
                ),
                CheckboxListTile(
                  title: const Text('Pohon Tumbang'),
                  value: _selectedCategories.contains('Pohon Tumbang'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Pohon Tumbang');
                      } else {
                        _selectedCategories.remove('Pohon Tumbang');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary:
                      Icon(Icons.forest_outlined, color: Colors.green.shade700),
                ),
                CheckboxListTile(
                  title: const Text('Vandalisme'),
                  value: _selectedCategories.contains('Vandalisme'),
                  onChanged: (val) {
                    setDialogState(() {
                      if (val == true) {
                        _selectedCategories.add('Vandalisme');
                      } else {
                        _selectedCategories.remove('Vandalisme');
                      }
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                  secondary: Icon(Icons.brush_outlined, color: Colors.purple),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {}); // Refresh main screen
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
              ),
              child: const Text('Terapkan'),
            ),
          ],
        ),
      ),
    );
  }
}
