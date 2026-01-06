import 'package:flutter/material.dart';
import 'package:sarmad/core/theme/app_palette.dart';
import 'package:sarmad/feature/post_screen/presentation/pages/posts_page.dart';
import 'package:sarmad/feature/user_screen/presentation/pages/home_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
   int currentPage = 0;

  List<Widget> pages = [
              HomePage(),
            PostsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: IndexedStack(index: currentPage, children: pages),
        bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        currentIndex: currentPage,
          items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline, color: AppPalette.primaryColor),
            label: 'Users',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dynamic_feed_outlined, color: AppPalette.primaryColor),
            label: 'Posts',
          ),
        ],),
      );
  }
}