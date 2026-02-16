import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/NewsScreen/categoryScreen.dart';
import 'package:flutter_application_1/NewsScreen/homeScreen.dart';

import 'package:flutter_application_1/profile/profile.dart';
// import 'package:flutter_application_1/profile/SettingScreen.dart';
// import 'package:flutter_application_1/profile/profile.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  int _currentNavIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = const [Homescreen(), Categoryscreen(), ProfileScreen()];
  }

  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedFontSize: 20,
        unselectedFontSize: 14,
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white,
        // showUnselectedLabels: false,
        elevation: 0,
        selectedIconTheme: const IconThemeData(color: Colors.amber, size: 40),
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.list_bullet),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            label: "Profile",
          ),
        ],
      ),
      body: _pages[_currentNavIndex],
    );
  }
}
