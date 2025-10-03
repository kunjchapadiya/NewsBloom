import 'package:dronacharya/Chemical/chemical.dart';
import 'package:dronacharya/Home/home.dart';
import 'package:dronacharya/Profile/profile.dart';
import 'package:flutter/material.dart';
import '../Booking/service.dart';

class Bottombar extends StatefulWidget {
  @override
  State<Bottombar> createState() => _BottombarState();
}

class _BottombarState extends State<Bottombar> {
  int currentIndex = 0;

  // Pages list
  List<Widget> pages = [
    Home(),
    Service(),
    Chemical(),
    Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: "Service",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_florist),
            label: "Fertilizer",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
