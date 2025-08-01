import 'package:flutter/material.dart';
import 'package:second_cocktail_app/presentation/pages/home/tabs/explore/explore_tab.dart';
import 'package:second_cocktail_app/presentation/pages/home/tabs/favorites/favorites_tab.dart';
import 'package:second_cocktail_app/presentation/theme/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = [
    ExploreTab(),
    FavoritesTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(

      child: Scaffold(
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.explore),
              label: 'Esplora',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Preferiti',

            ),
          ],
          selectedItemColor: AppColors.darkColor,
        ),
      ),
    );
  }
}



