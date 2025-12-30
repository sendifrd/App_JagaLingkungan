import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/report_provider.dart';
import '../report/create_report_screen.dart';
import '../report/report_list_screen.dart';
import '../education/education_screen.dart';
import '../map/map_screen.dart';
import 'edit_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  DateTime? currentBackPressTime;


  final List<Widget> _pages = [
    const DashboardTab(),
    const MapScreen(),
    const EducationScreen(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {


    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        DateTime now = DateTime.now();
        if (currentBackPressTime == null ||
            now.difference(currentBackPressTime!) > const Duration(seconds: 2)) {
          currentBackPressTime = now;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Tekan sekali lagi untuk keluar'),
              duration: Duration(seconds: 2),
            ),
          );
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        extendBody: true, // For transparency if needed, but white bg is fine
        body: _pages[_currentIndex],
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const CreateReportScreen()));
          },
          backgroundColor: const Color(0xFF2E7D32),
          shape: const CircleBorder(),
          child: const Icon(Icons.add, color: Colors.white, size: 30),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          selectedItemColor: const Color(0xFF2E7D32),
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          onTap: (val) => setState(() => _currentIndex = val),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.map_outlined),
                label: 'Map'), // Using Map icon as per image
            BottomNavigationBarItem(
                icon: Icon(Icons.menu_book_outlined),
                label: 'Education'), // Placeholder logic
            BottomNavigationBarItem(
                icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> {
  @override
  void initState() {
    super.initState();
    // Fetch reports when dashboard loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = Provider.of<AuthProvider>(context, listen: false).token;
      if (token != null) {
        Provider.of<ReportProvider>(context, listen: false).fetchReports(token);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;
    final name = user?.name.split(' ').first ?? "Warga";

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Halo",
                        style: TextStyle(fontSize: 18, color: Colors.grey)),
                    Text("$name!",
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32))),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    // Navigate to profile tab by finding parent HomeScreen
                    final homeState =
                        context.findAncestorStateOfType<_HomeScreenState>();
                    if (homeState != null) {
                      homeState.setState(() {
                        homeState._currentIndex = 3;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xFF2E7D32), width: 2)),
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: Color(0xFF2E7D32)),
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 30),

            // Laporan Saya Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                  border: Border.all(color: Colors.green.withOpacity(0.1))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Laporan Saya",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Icon(Icons.assignment_outlined, color: Color(0xFF2E7D32))
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Stats Row
                  Consumer<ReportProvider>(
                    builder: (context, reportProvider, child) {
                      final reports = reportProvider.reports;
                      final pending = reports.where((r) => r.status == "Pending" || r.status == "Approved").length;
                      final inProgress = reports.where((r) => r.status == "Diproses").length;
                      final done = reports.where((r) => r.status == "Selesai").length;
                      
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem("$pending", "Terkirim", Colors.orange),
                          _buildVerticalDivider(),
                          _buildStatItem("$inProgress", "Proses", Colors.blue),
                          _buildVerticalDivider(),
                          _buildStatItem("$done", "Selesai", Colors.green),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate to Report List Screen
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ReportListScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          elevation: 0),
                      child: const Text("Lihat Riwayat Laporan"),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),
            // Menu / Quick Actions (Derived from general layout structure)
            const Text("Jelajahi",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: [
                _buildMenuCard(
                  context,
                  Icons.article_outlined,
                  "Berita Lingkungan",
                  Colors.green,
                  () {
                    Navigator.pushNamed(context, '/news');
                  },
                ),
                _buildMenuCard(
                  context,
                  Icons.school_outlined,
                  "Edukasi",
                  Colors.orange,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EducationScreen(),
                      ),
                    );
                  },
                ),
                _buildMenuCard(
                  context,
                  Icons.map_outlined,
                  "Peta Persebaran",
                  Colors.blue,
                  () {
                    Navigator.pushNamed(context, '/map');
                  },
                ),
                _buildMenuCard(
                  context,
                  Icons.volunteer_activism_outlined,
                  "Donasi & Aksi",
                  Colors.red,
                  () {
                    Navigator.pushNamed(context, '/donation');
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(height: 30, width: 1, color: Colors.grey.withOpacity(0.3));
  }

  Widget _buildStatItem(String count, String label, Color color) {
    return Column(
      children: [
        Text(count,
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildMenuCard(BuildContext context, IconData icon, String label,
      Color color, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    color: color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 8),
              Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 12))
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Profile Header
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.green,
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(user?.name ?? "Warga",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                Text(user?.email ?? "",
                    style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const EditProfileScreen()));
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text("Edit Profil"),
                )
              ],
            ),
          ),
          const SizedBox(
              height: 30), // Add spacing between profile info and logout button
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Apakah Anda yakin ingin keluar?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context); // Close dialog
                        Provider.of<AuthProvider>(context, listen: false).logout();
                        Navigator.pushNamedAndRemoveUntil(
                            context, '/welcome', (route) => false);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Logout", style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }
}
