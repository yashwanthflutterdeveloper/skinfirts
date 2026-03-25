import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:skinfirts/presentation/pages/Home/homepage.dart';
import 'package:skinfirts/presentation/pages/appointment/appointmentscreen.dart';
import 'package:skinfirts/presentation/pages/chat/chatscreen.dart';
import 'package:skinfirts/presentation/pages/profile/profileScreen.dart';

class bottomnavbar extends StatefulWidget {
  const bottomnavbar({super.key});

  @override
  State<bottomnavbar> createState() => _bottomnavbarState();
}

class _bottomnavbarState extends State<bottomnavbar> {
  int _currentIndex = 0;
  final List<Widget> _screens = const [
    HomePage(),
    Chatscreen(),
    Profilescreen(),
    AppointmentScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(

              icon: Icon(Icons.home),
              label: "home"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: "chat"
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "profile"
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_view_day_sharp),
            label: "calender",
          ),
        ],
      ),
    );
  }
}
