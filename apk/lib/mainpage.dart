import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:uasmobile/Page/OtherPage.dart';
import 'package:uasmobile/Page/SchoolPage.dart';
import 'package:uasmobile/Page/HomePage.dart';

class MainPage extends StatefulWidget {
  final String namaPanjang;
  final String username;
  final int idSiswa;

  const MainPage({
    super.key,
    required this.namaPanjang,
    required this.username,
    required this.idSiswa,
  });

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(
        namaPanjang: widget.namaPanjang,
        username: widget.username,
        idSiswa: widget.idSiswa,
      ),
      SchoolPage(),
      OtherPage(
        namaPanjang: widget.namaPanjang, // Kirimkan namaPanjang ke OtherPage
        username: widget.username,       // Kirimkan username ke OtherPage
        idSiswa: widget.idSiswa,         // Kirimkan idSiswa ke OtherPage
      ),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    bool isTablet = screenWidth >= 820 && screenHeight >= 1180;

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          top: isTablet ? 0 : 0,
          bottom: isTablet ? 0 : 0,
        ),
        child: Container(
          height: isTablet ? 90 : 60, // Menyesuaikan tinggi tab bar
          padding: EdgeInsets.only(
          top: isTablet ? 10 : 10,
          bottom: isTablet ? 0 : 0,
        ),
          child: CupertinoTabBar(
            currentIndex: _currentIndex,
            onTap: _onItemTapped,
            activeColor: Colors.purple,
            inactiveColor: Colors.grey,
            iconSize: isTablet ? 40 : 24,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.home),
                    SizedBox(height: 1),
                    Expanded(
                      child: Text(
                        'Home',
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              BottomNavigationBarItem(
                icon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.building_2_fill),
                    SizedBox(height: 1),
                    Expanded(
                      child: Text(
                        'Sekolah',
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              BottomNavigationBarItem(
                icon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.settings),
                    SizedBox(height: 1),
                    Expanded(
                      child: Text(
                        'Lainnya',
                        style: TextStyle(
                          fontSize: isTablet ? 18 : 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
