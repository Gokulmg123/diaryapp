import 'package:flutter/material.dart';
import 'package:notesapp/Screens/Homescreen.dart';
import 'package:notesapp/Screens/history.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedindex = 0;
  final List<Widget> _pages = [Homescreen(), History()];

  void _onitemtapped(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          children: [
            ListTile(
              title: Text('logout'),
              onTap: () async {
                SharedPreferences pref = await SharedPreferences.getInstance();
                pref.setBool('islog', false);
                Navigator.pushReplacementNamed(context, '/login');
              },
            ),
          ],
        ),
      ),
body: _pages[_selectedindex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.purple.shade100,
        currentIndex: _selectedindex,
        onTap:_onitemtapped,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'history'),
        ],
      ),
    );
  }
}
