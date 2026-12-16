import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'job_search_screen.dart';
import 'profile_screen.dart';
import 'city_screen.dart';
import 'goal_navigation.dart';
import 'temp_goal_page.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const JobSearchScreen(),
    const GroupListScreen(),
    const GoalNavigationScreen(),
    const CreateGoalScreen(), // This is the temporary goal creation screen
    ProfileScreen()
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
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Job Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book),
            label: 'City Comparison',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check_circle),
            label: 'Short Goals',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Goal Creation',
          ),
        ],
      ),
    );
  }
}