import 'package:flutter/material.dart';
import 'home_view.dart';
import 'favorite_view.dart';
import 'profile_view.dart';

class MainView extends StatefulWidget {
  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int _currentIndex = 0;
  final List<Widget> _fragments = [HomeView(), FavoriteView(), ProfileView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _fragments[_currentIndex],
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 6,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(
                Icons.grid_view_rounded,
                color: _currentIndex == 0 ? Colors.teal : Colors.grey,
              ),
              onPressed: () => setState(() => _currentIndex = 0),
            ),
            IconButton(
              icon: Icon(
                Icons.favorite_rounded,
                color: _currentIndex == 1 ? Colors.teal : Colors.grey,
              ),
              onPressed: () => setState(() => _currentIndex = 1),
            ),
            IconButton(
              icon: Icon(
                Icons.portrait_rounded,
                color: _currentIndex == 2 ? Colors.teal : Colors.grey,
              ),
              onPressed: () => setState(() => _currentIndex = 2),
            ),
          ],
        ),
      ),
    );
  }
}
