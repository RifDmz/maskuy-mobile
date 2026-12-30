import 'package:flutter/material.dart';
import 'acara.dart';
import 'jelajah.dart';
import 'blog.dart';
import 'beli_tiket.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;
  final List<String> _images = [
    'assets/beranda1.jpg',
    'assets/beranda2.jpg',
    'assets/beranda3.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.4);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        children: [
          const SizedBox(height: 12),
          Text(
            'Beranda',
            style: TextStyle(
              color: Colors.blue[800],
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _pageController,
              itemBuilder: (context, index) {
                final actualIndex = index % _images.length;
                return _buildAnimatedImageCard(actualIndex);
              },
            ),
          ),

          const SizedBox(height: 16),
          _buildIndicator(),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSmallImage(
                'assets/berandapage1.png',
                width: 112,
                height: 168,
              ),
              const SizedBox(width: 8),
              Column(
                children: [
                  _buildSmallImage('assets/berandapage2.png'),
                  const SizedBox(height: 8),
                  _buildSmallImage('assets/berandapage3.png'),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Temukan Pesona Taman Apung Mas Kemambang',
                      style: TextStyle(
                        color: Colors.blue[800],
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 90),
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
              ),
            ],
          ),
          const SizedBox(height: 32),
          const Text(
            'Taman Mas Kemambang, yang terletak di pusat kota Purwokerto, adalah destinasi wisata alam dengan danau buatan dan taman hijau. Cocok untuk rekreasi keluarga, tempat ini memiliki jalur jogging, area bermain anak, dan spot foto menarik, menawarkan suasana sejuk untuk melepas penat.',
            textAlign: TextAlign.justify,
            style: TextStyle(fontSize: 12, color: Colors.black, height: 1.6),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String text, bool isActive) {
    return TextButton(
      onPressed: () {
        if (text == 'Acara') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AcaraScreen()),
          );
        } else if (text == 'Jelajah') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const JelajahScreen()),
          );
        } else if (text == 'Blog') {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const BlogScreen()),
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

  Widget _buildAnimatedImageCard(int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double scale = 1.0;
        if (_pageController.hasClients) {
          double page =
              _pageController.page ?? _pageController.initialPage.toDouble();
          double difference = (page % _images.length) - index;
          scale = (1 - (difference.abs() * 0.3)).clamp(0.7, 1.0);
        }
        return Center(child: Transform.scale(scale: scale, child: child));
      },
      child: _buildImageCard(_images[index]),
    );
  }

  Widget _buildImageCard(String imagePath) {
    return Container(
      margin:  EdgeInsets.zero,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(2, 2)),
        ],
      ),
    );
  }

  Widget _buildSmallImage(
      String imagePath, {
        double width = 80,
        double height = 80,
      }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 24,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.blue[800],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }
}
