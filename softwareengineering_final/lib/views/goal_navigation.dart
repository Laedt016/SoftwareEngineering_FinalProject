import 'package:flutter/material.dart';
import 'short_goal_screen.dart';
import 'long_goal_screen.dart';

class GoalNavigationScreen extends StatefulWidget {
  const GoalNavigationScreen({super.key});

  @override
  State<GoalNavigationScreen> createState() => _GoalNavigationScreenState();
}

class _GoalNavigationScreenState extends State<GoalNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const ShortGoalScreen(),
    const LongGoalScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        
        items: const[
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Short Goals',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Long Goals',
          ),
        ],
      ),
    );
  }
}