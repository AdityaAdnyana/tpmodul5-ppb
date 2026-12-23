import 'package:flutter/material.dart';
import 'pages/page_satu.dart';
import 'pages/page_dua.dart';
import 'pages/page_tiga.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _daftarHalaman = const [
    PageSatu(),
    PageDua(),
    PageTiga(),
  ];

  void _pindahHalaman(int index) {
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          children: _daftarHalaman,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _pindahHalaman,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey[700],
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Page 1-I Putu Gde',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Page 2-Aditya',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Page 3-Stiti Adnyana',
          ),
        ],
      ),
    );
  }
}