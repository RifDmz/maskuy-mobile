import 'package:flutter/material.dart';
import 'home.dart';
import 'acara.dart';
import 'blog.dart';
import 'beli_tiket.dart';

class JelajahScreen extends StatelessWidget {
  const JelajahScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> exploreItems = [
      {
        'image': 'assets/jelajah1.png',
        'title': 'Danau yang Menenangkan',
        'desc':
            'Danau yang tenang dengan air yang jernih, memantulkan langit biru dan pepohonan di sekitarnya. Danau ini menjadi pusat keindahan alam di Taman Mas Kemambang, tempat yang sempurna untuk bersantai dan menikmati pemandangan alam.',
      },
      {
        'image': 'assets/jelajah2.jpg',
        'title': 'Tempat Bersantai di Pinggir Danau',
        'desc':
            'Sebuah deretan kursi kayu yang terletak di tepi danau, dikelilingi oleh pepohonan rindang. Kursi-kursi ini adalah tempat ideal bagi pengunjung untuk duduk, bersantai, atau menikmati angin sepoi-sepoi sambil memandang danau yang indah.',
      },
      {
        'image': 'assets/jelajah3.jpg',
        'title': 'Kedai Apung',
        'desc':
            'Sebuah kedai terapung di atas air, menyajikan minuman dan makanan ringan. Pengunjung bisa menikmati camilan langsung dari atas air, menambah pengalaman unik saat berkunjung ke Taman Mas Kemambang.',
      },
      {
        'image': 'assets/jelajah4.jpg',
        'title': 'Tempat Rekreasi di Danau',
        'desc':
            'Perahu berbentuk bebek warna-warni yang tersedia untuk disewa pengunjung. Bebek-bebekan ini menambah keseruan saat berkeliling danau, cocok untuk keluarga atau pasangan yang ingin menikmati pemandangan dari atas air.',
      },
      {
        'image': 'assets/jelajah5.jpg',
        'title': 'Taman Dengan Tanaman Hias',
        'desc':
            'Taman yang asri dengan berbagai jenis tanaman hias dan pepohonan rindang di kiri dan kanan jalan setapak. Tempat ini memberikan suasana segar dan sejuk, membuatnya sempurna untuk berjalan santai sambil menikmati keindahan alam.',
      },
      {
        'image': 'assets/jelajah6.jpg',
        'title': 'Rumah Makan Warras (Warung Rasa)',
        'desc':
            'Warung makan yang menyajikan aneka masakan lokal dengan rasa autentik. Warras adalah tempat yang tepat untuk istirahat dan menikmati hidangan lezat setelah berkeliling taman.',
      },
      {
        'image': 'assets/jelajah7.jpg',
        'title': 'Toilet',
        'desc':
            'Fasilitas toilet yang bersih dan nyaman tersedia di beberapa titik strategis di taman, memastikan kenyamanan bagi semua pengunjung.',
      },
      {
        'image': 'assets/jelajah8.jpg',
        'title': 'Tempat Bermain Anak',
        'desc':
            'Area bermain anak yang dilengkapi dengan berbagai permainan yang aman dan menarik. Tempat ini dirancang khusus untuk anak-anak agar mereka dapat bermain dan bersenang-senang. ',
      },
      {
        'image': 'assets/jelajah9.jpg',
        'title': 'Musholla',
        'desc':
            'Mushola yang bersih dan nyaman, menyediakan tempat bagi pengunjung untuk beribadah. Dengan suasana yang tenang, mushola ini memungkinkan pengunjung untuk menjalankan ibadah dengan khusyuk di tengah kesibukan taman.',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF0F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEFF6FB),
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset('assets/Maskuy.png', height: 88),
            _buildNavButton(context, 'Beranda', true),
            _buildNavButton(context, 'Acara', false),
            _buildNavButton(context, 'Jelajah', false),
            _buildNavButton(context, 'Blog', false),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Jelajah',
                  style: TextStyle(
                    color: Colors.blue[800],
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BeliTiketScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            for (var i = 0; i < exploreItems.length; i++) ...[
              _buildZigzagCard(
                imagePath: exploreItems[i]['image']!,
                title: exploreItems[i]['title']!,
                description: exploreItems[i]['desc']!,
                isImageLeft: i % 2 == 0,
              ),
              const SizedBox(height: 30),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildZigzagCard({
    required String imagePath,
    required String title,
    required String description,
    required bool isImageLeft,
  }) {
    final imageWidget = Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
        borderRadius: const BorderRadius.all(Radius.circular(16)),
      ),
    );

    final textWidget = Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              textAlign: TextAlign.left,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(2, 2)),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children:
            isImageLeft ? [imageWidget, textWidget] : [textWidget, imageWidget],
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String text, bool isActive) {
    return TextButton(
      onPressed: () {
        Widget? dest;
        if (text == 'Beranda') dest = const HomeScreen();
        if (text == 'Acara') dest = const AcaraScreen();
        if (text == 'Blog') dest = const BlogScreen();
        if (dest != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => dest!),
          );
        }
      },
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? Colors.black : Colors.grey[800],
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}