import 'package:flutter/material.dart';
import 'beli_tiket.dart';
import 'home.dart';
import 'jelajah.dart';
import 'blog.dart';

class AcaraScreen extends StatelessWidget {
  const AcaraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> events = [
      {
        'imagePath': 'assets/acara1.jpg',
        'month': 'MAR',
        'day': '22',
        'title': 'Festival Kembang Api',
        'description':
            'Festival Kembang Api di Taman Mas Kemambang hadir sebagai puncak perayaan yang spektakuler.',
      },
      {
        'imagePath': 'assets/acara2.jpg',
        'month': 'MEI',
        'day': '13',
        'title': 'Pertunjukan Wayang Kulit',
        'description':
            'Pertunjukan Wayang Kulit akan menghadirkan kisah-kisah epik yang dipimpin oleh dalang berpengalaman.',
      },
      {
        'imagePath': 'assets/acara3.jpg',
        'month': 'JUN',
        'day': '05',
        'title': 'Lomba Mewarnai Anak',
        'description':
            'Sebuah kompetisi kreatif yang mengajak anak-anak untuk mengekspresikan imajinasi melalui seni.',
      },
      {
        'imagePath': 'assets/acara4.jpg',
        'month': 'SEP',
        'day': '26',
        'title': 'Pentas Musik Akustik',
        'description':
            'Pengunjung bisa menikmati musik santai sembari menikmati suasana taman.',
      },
      {
        'imagePath': 'assets/acara5.jpg',
        'month': 'OKT',
        'day': '15',
        'title': 'Festival Lampion',
        'description':
            'Suasana dihiasi cahaya lampion yang menambah keindahan danau, menciptakan magis dan romantis.',
      },
      {
        'imagePath': 'assets/acara6.jpg',
        'month': 'NOV',
        'day': '03',
        'title': 'Senam Pagi Bersama',
        'description':
            'Acara masyarakat yang ingin menjaga kesehatan dengan olahraga sambil menikmati udara segar taman.',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Acara',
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
                        builder: (context) => const BeliTiketScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                  ),
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            for (var event in events) ...[
              _buildEventCard(
                imagePath: event['imagePath']!,
                month: event['month']!,
                day: event['day']!,
                title: event['title']!,
                description: event['description']!,
              ),
              const SizedBox(height: 30),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
      BuildContext context, String text, bool isActive) {
    return TextButton(
      onPressed: () {
        Widget? dest;
        if (text == 'Beranda') dest = const HomeScreen();
        if (text == 'Jelajah') dest = const JelajahScreen();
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

  Widget _buildEventCard({
    required String imagePath,
    required String month,
    required String day,
    required String title,
    required String description,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(2, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              imagePath,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Text(
                      month,
                      style: TextStyle(
                        color: Colors.blue[800],
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      day,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}