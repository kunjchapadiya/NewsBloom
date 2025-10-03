import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../Authentication/forgotPassword.dart';
import '../Authentication/login.dart';
import 'myService.dart';
import 'customerSupport.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? username;

  @override
  void initState() {
    super.initState();
    _fetchUsername();
  }

  Future<void> _fetchUsername() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final doc = await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .get();

        if (doc.exists) {
          setState(() {
            username = doc.data()?["username"] ?? "No Name";
          });
        }
      }
    } catch (e) {
      print("Error fetching username: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.green,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'DronAcharya',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            InkWell(
              child: const Icon(Icons.notifications, color: Colors.white),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ✅ User info card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: InkWell(
                onTap: () {},
                child: Container(
                  width: MediaQuery.of(context).size.width - 20,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/image/man.png'),
                        ),
                        Text(
                          username ?? "Unknown user",
                          style: const TextStyle(
                            fontSize: 28,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),



            // ✅ Forgot Password card
            _buildMenuCard(
              icon: Icons.lock,
              title: "Forgot Password",
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => ForgotPassword()));
              },
            ),

            const SizedBox(height: 20),

            // ✅ Customer Support card
            _buildMenuCard(
              icon: Icons.support_agent,
              title: "Customer Support",
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => CustomerSupport()));
              },
            ),

            const SizedBox(height: 20),

            // ✅ Logout card
            _buildMenuCard(
              icon: Icons.logout,
              title: "Logout",
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) =>  Login()));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
      {required IconData icon,
        required String title,
        required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.green.shade700, size: 35),
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 22)),
            ],
          ),
        ),
      ),
    );
  }
}
