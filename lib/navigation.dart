import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/EDUCATION.dart';
import 'pages/projects_page.dart';
import 'pages/BUSINESS_ADMINISTRATION.dart';
import 'pages/contact_page.dart';
import 'pages/COMPUTERSTUDIES.dart';

class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State {
  int _selectedIndex = 2; // Start with Homepage (center tab)
  PageController _pageController = PageController(initialPage: 2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          EDUCATION(),
          ACCOUNTANCY(),
          COMPUTERSTUDIES(),
          HomePage(),
          GalleryPage(),
          COMPUTERSTUDIES(),
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        elevation: 8.0,
        backgroundColor: Colors.white,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'EDUCATION'),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: 'ACCOUNTANCY'),
          BottomNavigationBarItem(icon: Icon(Icons.computer), label: 'COMPUTER STUDIES'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.money), label: 'BUSINESS ADMINISTRATION'),
          BottomNavigationBarItem(icon: Icon(Icons.factory), label: 'ENTREPRENEURSHIP'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'About ME'),
        ],
      ),
    );
  }

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}