import 'package:flutter/material.dart';
import '../../utils/navigation_helper.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: NavigationHelper.buildBackToHomeButton(context,
            color: Colors.white),
        title: const Text('Berita Lingkungan'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _newsItems.length,
        itemBuilder: (context, index) {
          final news = _newsItems[index];
          return _buildNewsCard(context, news);
        },
      ),
    );
  }

  Widget _buildNewsCard(BuildContext context, NewsItem news) {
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
              builder: (_) => NewsDetailScreen(news: news),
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
                height: 180,
                width: double.infinity,
                color: news.color.withOpacity(0.2),
                child: Icon(
                  news.icon,
                  size: 80,
                  color: news.color,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: news.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      news.category,
                      style: TextStyle(
                        color: news.color,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Title
                  Text(
                    news.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Summary
                  Text(
                    news.summary,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  // Date and Read More
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        news.date,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                      Text(
                        'Baca Selengkapnya →',
                        style: TextStyle(
                          fontSize: 12,
                          color: news.color,
                          fontWeight: FontWeight.bold,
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
}

class NewsDetailScreen extends StatelessWidget {
  final NewsItem news;

  const NewsDetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: NavigationHelper.buildBackToHomeButton(context,
            color: Colors.white),
        title: const Text('Detail Berita'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            Container(
              height: 250,
              width: double.infinity,
              color: news.color.withOpacity(0.2),
              child: Icon(
                news.icon,
                size: 100,
                color: news.color,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: news.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      news.category,
                      style: TextStyle(
                        color: news.color,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Title
                  Text(
                    news.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Date
                  Text(
                    news.date,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Content
                  Text(
                    news.content,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.6,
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
}

// Model
class NewsItem {
  final String title;
  final String summary;
  final String content;
  final String category;
  final String date;
  final IconData icon;
  final Color color;

  NewsItem({
    required this.title,
    required this.summary,
    required this.content,
    required this.category,
    required this.date,
    required this.icon,
    required this.color,
  });
}

// Sample Data
final List<NewsItem> _newsItems = [
  NewsItem(
    title: 'Program Penghijauan Kota Jakarta Capai Target 1 Juta Pohon',
    summary:
        'Pemerintah DKI Jakarta berhasil menanam 1 juta pohon dalam program penghijauan tahun ini.',
    content:
        '''Program penghijauan yang dicanangkan Pemerintah Provinsi DKI Jakarta telah mencapai target penanaman 1 juta pohon. Program ini melibatkan partisipasi aktif dari masyarakat, sekolah, dan perusahaan swasta.

Gubernur DKI Jakarta menyatakan bahwa program ini merupakan bagian dari upaya mengurangi polusi udara dan meningkatkan kualitas lingkungan hidup di ibu kota. Pohon-pohon yang ditanam meliputi berbagai jenis tanaman yang cocok untuk iklim tropis dan mampu menyerap polutan udara dengan baik.

Ke depannya, program ini akan terus dilanjutkan dengan target yang lebih ambisius. Pemerintah juga mengajak seluruh warga Jakarta untuk ikut serta dalam menjaga dan merawat pohon-pohon yang telah ditanam.''',
    category: 'Penghijauan',
    date: '10 Desember 2025',
    icon: Icons.park,
    color: Colors.green,
  ),
  NewsItem(
    title: 'Kampanye Pengurangan Plastik Sekali Pakai Dimulai',
    summary:
        'Gerakan nasional untuk mengurangi penggunaan plastik sekali pakai resmi diluncurkan.',
    content:
        '''Kementerian Lingkungan Hidup dan Kehutanan meluncurkan kampanye nasional untuk mengurangi penggunaan plastik sekali pakai. Kampanye ini menargetkan pengurangan hingga 70% dalam 2 tahun ke depan.

Program ini melibatkan berbagai sektor, mulai dari retail, restoran, hingga industri manufaktur. Pemerintah juga memberikan insentif bagi pelaku usaha yang beralih ke kemasan ramah lingkungan.

Masyarakat diajak untuk mulai menggunakan tas belanja yang dapat digunakan berulang kali, membawa botol minum sendiri, dan menghindari sedotan plastik. Berbagai komunitas lingkungan juga turut mendukung kampanye ini dengan mengadakan edukasi di berbagai daerah.''',
    category: 'Pengurangan Sampah',
    date: '9 Desember 2025',
    icon: Icons.shopping_bag,
    color: Colors.orange,
  ),
  NewsItem(
    title: 'Teknologi Baru Daur Ulang Sampah Elektronik Dikembangkan',
    summary:
        'Peneliti Indonesia berhasil mengembangkan teknologi daur ulang e-waste yang lebih efisien.',
    content:
        '''Tim peneliti dari Institut Teknologi Bandung berhasil mengembangkan teknologi baru untuk mendaur ulang sampah elektronik (e-waste) dengan tingkat efisiensi yang lebih tinggi. Teknologi ini mampu memisahkan komponen logam berharga dari perangkat elektronik bekas dengan lebih efektif.

Sampah elektronik merupakan salah satu jenis limbah yang terus meningkat seiring dengan perkembangan teknologi. Teknologi daur ulang ini diharapkan dapat mengurangi dampak negatif e-waste terhadap lingkungan sekaligus memberikan nilai ekonomi dari material yang dapat didaur ulang.

Pemerintah berencana untuk mengimplementasikan teknologi ini di berbagai pusat daur ulang di Indonesia. Diharapkan teknologi ini dapat menjadi solusi untuk mengatasi permasalahan sampah elektronik yang semakin menumpuk.''',
    category: 'Teknologi',
    date: '8 Desember 2025',
    icon: Icons.devices,
    color: Colors.blue,
  ),
  NewsItem(
    title: 'Komunitas Peduli Lingkungan Bersihkan Pantai Ancol',
    summary:
        'Ratusan relawan berkumpul untuk membersihkan sampah plastik di Pantai Ancol.',
    content:
        '''Aksi bersih-bersih pantai yang diinisiasi oleh komunitas peduli lingkungan berhasil mengumpulkan lebih dari 2 ton sampah plastik dari Pantai Ancol. Kegiatan ini diikuti oleh ratusan relawan dari berbagai kalangan.

Sampah yang dikumpulkan sebagian besar berupa botol plastik, kantong plastik, dan styrofoam. Semua sampah yang terkumpul akan dipilah dan dikirim ke fasilitas daur ulang untuk diproses lebih lanjut.

Ketua komunitas menyatakan bahwa aksi ini akan terus dilakukan secara rutin setiap bulan. Mereka juga mengajak masyarakat untuk lebih peduli terhadap kebersihan lingkungan dan mengurangi penggunaan plastik sekali pakai.''',
    category: 'Aksi Sosial',
    date: '7 Desember 2025',
    icon: Icons.beach_access,
    color: Colors.cyan,
  ),
  NewsItem(
    title: 'Energi Terbarukan: Panel Surya Gratis untuk Rumah Warga',
    summary:
        'Program pemerintah memberikan panel surya gratis untuk 10.000 rumah tangga.',
    content:
        '''Kementerian Energi dan Sumber Daya Mineral meluncurkan program pemberian panel surya gratis untuk 10.000 rumah tangga di seluruh Indonesia. Program ini bertujuan untuk mendorong penggunaan energi terbarukan dan mengurangi ketergantungan pada energi fosil.

Rumah tangga yang terpilih akan mendapatkan instalasi panel surya lengkap dengan kapasitas yang disesuaikan dengan kebutuhan listrik mereka. Diperkirakan program ini dapat mengurangi emisi karbon hingga 50.000 ton per tahun.

Pemerintah juga memberikan pelatihan kepada warga tentang cara merawat dan memaksimalkan penggunaan panel surya. Program ini merupakan bagian dari komitmen Indonesia untuk mencapai target net zero emission pada tahun 2060.''',
    category: 'Energi Terbarukan',
    date: '6 Desember 2025',
    icon: Icons.solar_power,
    color: Colors.amber,
  ),
];
