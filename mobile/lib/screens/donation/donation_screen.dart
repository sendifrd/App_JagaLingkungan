import 'package:flutter/material.dart';

class DonationScreen extends StatelessWidget {
  const DonationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Donasi & Aksi'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF2E7D32),
                    const Color(0xFF2E7D32).withOpacity(0.8),
                  ],
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.volunteer_activism,
                    size: 60,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Mari Berkontribusi',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Bersama kita jaga lingkungan untuk masa depan yang lebih baik',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

            // Tabs
            DefaultTabController(
              length: 2,
              child: Column(
                children: [
                  const TabBar(
                    labelColor: Color(0xFF2E7D32),
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Color(0xFF2E7D32),
                    tabs: [
                      Tab(text: 'Kampanye Donasi'),
                      Tab(text: 'Aksi Volunteer'),
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.7,
                    child: TabBarView(
                      children: [
                        _buildDonationTab(context),
                        _buildVolunteerTab(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDonationTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _donationCampaigns.length,
      itemBuilder: (context, index) {
        final campaign = _donationCampaigns[index];
        return _buildDonationCard(context, campaign);
      },
    );
  }

  Widget _buildVolunteerTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _volunteerEvents.length,
      itemBuilder: (context, index) {
        final event = _volunteerEvents[index];
        return _buildVolunteerCard(context, event);
      },
    );
  }

  Widget _buildDonationCard(BuildContext context, DonationCampaign campaign) {
    final progress = campaign.collected / campaign.target;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DonationDetailScreen(campaign: campaign),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: Container(
                height: 150,
                width: double.infinity,
                color: campaign.color.withOpacity(0.2),
                child: Icon(
                  campaign.icon,
                  size: 60,
                  color: campaign.color,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    campaign.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Description
                  Text(
                    campaign.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  // Progress Bar
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Rp ${_formatNumber(campaign.collected)}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                          Text(
                            'dari Rp ${_formatNumber(campaign.target)}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: Colors.grey[200],
                          valueColor:
                              AlwaysStoppedAnimation<Color>(campaign.color),
                          minHeight: 8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${(progress * 100).toStringAsFixed(0)}% tercapai • ${campaign.daysLeft} hari lagi',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVolunteerCard(BuildContext context, VolunteerEvent event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VolunteerDetailScreen(event: event),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: event.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(event.icon, color: event.color, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          event.organizer,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildEventInfo(Icons.calendar_today, event.date),
              const SizedBox(height: 8),
              _buildEventInfo(Icons.access_time, event.time),
              const SizedBox(height: 8),
              _buildEventInfo(Icons.location_on, event.location),
              const SizedBox(height: 8),
              _buildEventInfo(Icons.people,
                  '${event.participants}/${event.maxParticipants} peserta'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _showJoinDialog(context, event);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: event.color,
                  ),
                  child: const Text('Daftar Sekarang'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEventInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
        ),
      ],
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}jt';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(0)}rb';
    }
    return number.toString();
  }

  void _showJoinDialog(BuildContext context, VolunteerEvent event) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Daftar Volunteer'),
        content:
            Text('Apakah Anda yakin ingin mendaftar untuk "${event.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      'Pendaftaran berhasil! Kami akan menghubungi Anda segera.'),
                  backgroundColor: Color(0xFF2E7D32),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
            ),
            child: const Text('Daftar'),
          ),
        ],
      ),
    );
  }
}

// Detail Screens
class DonationDetailScreen extends StatelessWidget {
  final DonationCampaign campaign;

  const DonationDetailScreen({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final progress = campaign.collected / campaign.target;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Kampanye'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            Container(
              height: 200,
              width: double.infinity,
              color: campaign.color.withOpacity(0.2),
              child: Icon(
                campaign.icon,
                size: 80,
                color: campaign.color,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    campaign.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Progress
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Rp ${_formatNumber(campaign.collected)}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                          Text(
                            'dari Rp ${_formatNumber(campaign.target)}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: Colors.grey[200],
                          valueColor:
                              AlwaysStoppedAnimation<Color>(campaign.color),
                          minHeight: 10,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${(progress * 100).toStringAsFixed(0)}% tercapai',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            '${campaign.daysLeft} hari lagi',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    campaign.fullDescription,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showDonationDialog(context);
                      },
                      icon: const Icon(Icons.volunteer_activism),
                      label: const Text('Donasi Sekarang'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: campaign.color,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}jt';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(0)}rb';
    }
    return number.toString();
  }

  void _showDonationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pilih Nominal Donasi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildDonationOption(context, 50000),
            _buildDonationOption(context, 100000),
            _buildDonationOption(context, 250000),
            _buildDonationOption(context, 500000),
          ],
        ),
      ),
    );
  }

  Widget _buildDonationOption(BuildContext context, int amount) {
    return ListTile(
      title: Text('Rp ${_formatNumber(amount)}'),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text('Terima kasih atas donasi Rp ${_formatNumber(amount)}!'),
            backgroundColor: const Color(0xFF2E7D32),
          ),
        );
      },
    );
  }
}

class VolunteerDetailScreen extends StatelessWidget {
  final VolunteerEvent event;

  const VolunteerDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aksi'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero
            Container(
              height: 200,
              width: double.infinity,
              color: event.color.withOpacity(0.2),
              child: Icon(
                event.icon,
                size: 80,
                color: event.color,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Oleh ${event.organizer}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildInfoCard(Icons.calendar_today, 'Tanggal', event.date),
                  _buildInfoCard(Icons.access_time, 'Waktu', event.time),
                  _buildInfoCard(Icons.location_on, 'Lokasi', event.location),
                  _buildInfoCard(Icons.people, 'Peserta',
                      '${event.participants}/${event.maxParticipants} orang'),
                  const SizedBox(height: 24),
                  const Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    event.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showJoinDialog(context);
                      },
                      icon: const Icon(Icons.how_to_reg),
                      label: const Text('Daftar Sekarang'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: event.color,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: event.color),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showJoinDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Daftar Volunteer'),
        content:
            Text('Apakah Anda yakin ingin mendaftar untuk "${event.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      'Pendaftaran berhasil! Kami akan menghubungi Anda segera.'),
                  backgroundColor: Color(0xFF2E7D32),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
            ),
            child: const Text('Daftar'),
          ),
        ],
      ),
    );
  }
}

// Models
class DonationCampaign {
  final String title;
  final String description;
  final String fullDescription;
  final int target;
  final int collected;
  final int daysLeft;
  final IconData icon;
  final Color color;

  DonationCampaign({
    required this.title,
    required this.description,
    required this.fullDescription,
    required this.target,
    required this.collected,
    required this.daysLeft,
    required this.icon,
    required this.color,
  });
}

class VolunteerEvent {
  final String title;
  final String description;
  final String organizer;
  final String date;
  final String time;
  final String location;
  final int participants;
  final int maxParticipants;
  final IconData icon;
  final Color color;

  VolunteerEvent({
    required this.title,
    required this.description,
    required this.organizer,
    required this.date,
    required this.time,
    required this.location,
    required this.participants,
    required this.maxParticipants,
    required this.icon,
    required this.color,
  });
}

// Sample Data
final List<DonationCampaign> _donationCampaigns = [
  DonationCampaign(
    title: 'Tanam 1000 Pohon untuk Jakarta Hijau',
    description:
        'Mari bersama-sama menghijaukan Jakarta dengan menanam 1000 pohon',
    fullDescription:
        '''Program penanaman 1000 pohon ini bertujuan untuk mengurangi polusi udara di Jakarta dan menciptakan lingkungan yang lebih hijau dan asri. 

Dana yang terkumpul akan digunakan untuk:
- Pembelian bibit pohon berkualitas
- Peralatan penanaman
- Perawatan pohon selama 1 tahun
- Koordinasi dengan pemerintah setempat

Setiap donasi Anda sangat berarti untuk masa depan Jakarta yang lebih hijau!''',
    target: 50000000,
    collected: 35000000,
    daysLeft: 15,
    icon: Icons.park,
    color: Colors.green,
  ),
  DonationCampaign(
    title: 'Bersihkan Pantai dari Sampah Plastik',
    description:
        'Bantu kami membersihkan pantai dari sampah plastik yang mencemari laut',
    fullDescription:
        '''Sampah plastik di pantai menjadi ancaman serius bagi ekosistem laut. Program ini akan membersihkan 5 pantai di Jakarta dari sampah plastik.

Dana akan digunakan untuk:
- Peralatan pembersihan
- Transportasi volunteer
- Pengolahan sampah plastik
- Edukasi masyarakat pesisir

Mari selamatkan laut kita bersama-sama!''',
    target: 30000000,
    collected: 18000000,
    daysLeft: 20,
    icon: Icons.beach_access,
    color: Colors.blue,
  ),
  DonationCampaign(
    title: 'Bank Sampah untuk Komunitas',
    description: 'Dukung pembangunan bank sampah di 10 kelurahan',
    fullDescription:
        '''Bank sampah adalah solusi untuk mengelola sampah dengan lebih baik. Program ini akan membangun 10 bank sampah di berbagai kelurahan.

Manfaat program:
- Mengurangi sampah yang masuk TPA
- Memberikan penghasilan tambahan untuk warga
- Edukasi pengelolaan sampah
- Menciptakan lingkungan yang lebih bersih

Investasi Anda untuk masa depan yang lebih bersih!''',
    target: 75000000,
    collected: 45000000,
    daysLeft: 30,
    icon: Icons.recycling,
    color: Colors.orange,
  ),
];

final List<VolunteerEvent> _volunteerEvents = [
  VolunteerEvent(
    title: 'Aksi Bersih-Bersih Sungai Ciliwung',
    description:
        '''Join kami dalam aksi bersih-bersih Sungai Ciliwung! Kita akan membersihkan sampah di sepanjang sungai dan memberikan edukasi kepada warga sekitar tentang pentingnya menjaga kebersihan sungai.

Yang perlu dibawa:
- Pakaian yang nyaman
- Sarung tangan (jika punya)
- Botol minum
- Semangat untuk lingkungan!

Peralatan pembersihan akan disediakan oleh panitia.''',
    organizer: 'Komunitas Peduli Ciliwung',
    date: '15 Desember 2025',
    time: '07:00 - 12:00 WIB',
    location: 'Tepi Sungai Ciliwung, Manggarai',
    participants: 45,
    maxParticipants: 100,
    icon: Icons.water,
    color: Colors.blue,
  ),
  VolunteerEvent(
    title: 'Penanaman Pohon di Taman Kota',
    description:
        '''Mari bersama-sama menanam pohon di Taman Kota untuk menciptakan ruang hijau yang lebih luas. Kegiatan ini cocok untuk semua usia!

Agenda:
- Briefing dan pembagian bibit
- Penanaman pohon
- Pemasangan papan nama
- Makan siang bersama

Bibit pohon dan peralatan sudah disediakan. Ayo ajak keluarga dan teman!''',
    organizer: 'Dinas Lingkungan Hidup DKI',
    date: '18 Desember 2025',
    time: '08:00 - 13:00 WIB',
    location: 'Taman Menteng, Jakarta Pusat',
    participants: 67,
    maxParticipants: 150,
    icon: Icons.park,
    color: Colors.green,
  ),
  VolunteerEvent(
    title: 'Workshop Daur Ulang Sampah Plastik',
    description:
        '''Belajar cara mengubah sampah plastik menjadi produk yang berguna! Workshop ini akan mengajarkan teknik daur ulang plastik menjadi berbagai kerajinan.

Materi workshop:
- Pengenalan jenis-jenis plastik
- Teknik daur ulang sederhana
- Membuat kerajinan dari plastik bekas
- Tips bisnis produk daur ulang

Peserta akan mendapat sertifikat dan starter kit!''',
    organizer: 'Yayasan Lingkungan Hijau',
    date: '20 Desember 2025',
    time: '13:00 - 17:00 WIB',
    location: 'Gedung Serbaguna, Kuningan',
    participants: 28,
    maxParticipants: 50,
    icon: Icons.recycling,
    color: Colors.orange,
  ),
  VolunteerEvent(
    title: 'Kampanye Kurangi Plastik Sekali Pakai',
    description:
        '''Bergabunglah dalam kampanye door-to-door untuk mengedukasi masyarakat tentang bahaya plastik sekali pakai dan alternatifnya.

Kegiatan:
- Training kampanye
- Pembagian materi edukasi
- Kunjungan ke rumah warga
- Pembagian tas belanja ramah lingkungan

Volunteer akan mendapat kaos dan goodie bag!''',
    organizer: 'Gerakan Indonesia Bebas Plastik',
    date: '22 Desember 2025',
    time: '09:00 - 15:00 WIB',
    location: 'Kelurahan Tebet, Jakarta Selatan',
    participants: 35,
    maxParticipants: 80,
    icon: Icons.campaign,
    color: Colors.red,
  ),
];
