import 'package:flutter/material.dart';
import 'package:job_seek_mobile/screens/Home_screen.dart';
import 'package:job_seek_mobile/screens/pages/Notification.dart';
import 'package:job_seek_mobile/screens/pages/bookmark.dart';
import 'package:job_seek_mobile/screens/pages/message.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    Message(),
    Bookmark(),
    Notification1()
  ];

  Widget _navIcon(IconData icon, int index) {
    final bool isSelected = _currentIndex == index;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 26, color: isSelected ? Colors.green : Colors.grey),
        const SizedBox(height: 4),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 6,
          width: 6,
          decoration: BoxDecoration(
            color: isSelected ? Colors.green : Colors.transparent,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        showSelectedLabels: false,
        showUnselectedLabels: false,
         selectedItemColor: Colors.green,
         unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: _navIcon(Icons.home_filled, 0), label: ''),
          BottomNavigationBarItem(icon: _navIcon(Icons.email_rounded, 1), label: ''),
          BottomNavigationBarItem(icon: _navIcon(Icons.bookmark, 2), label: ''),
          BottomNavigationBarItem(icon: _navIcon(Icons.widgets, 3), label: ''),
        ],
      ),
    );
  }
}
