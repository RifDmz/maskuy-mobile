import 'package:flutter/material.dart';
import 'home.dart';
import 'acara.dart';
import 'jelajah.dart';
import 'beli_tiket.dart';

class BlogScreen extends StatelessWidget {
  const BlogScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  'Blog',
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
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    'Beli Sekarang',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Center(
              child: Text(
              'Sejarah Taman Apung Mas Kemambang',
                style: TextStyle(
                color: Colors.blue[800],
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            ),
            SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/blog.png', fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            const Text(
              'Awalnya merupakan lahan kosong, Taman Apung Mas Kemambang kini menjadi ruang publik hijau yang menarik di Purwokerto. Dibangun sejak awal 2010-an, taman ini menawarkan fasilitas seperti jembatan apung, kolam, taman bunga, dan area bermain anak. Selain sebagai tempat rekreasi, taman ini juga berperan dalam pelestarian lingkungan melalui penanaman pohon dan tanaman hias. Kini, taman ini menjadi destinasi favorit warga dan wisatawan untuk bersantai dan menikmati keindahan alam.',
                textAlign: TextAlign.justify,
                style: TextStyle(
                fontSize: 12,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String text, bool isActive) {
    return TextButton(
      onPressed: () {
        if (text == 'Beranda') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        }
        if (text == 'Acara') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const AcaraScreen()),
          );
        }
        if (text == 'Jelajah') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const JelajahScreen()),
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
