import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart'; // Added for BuildContext, Navigator, MaterialPageRoute
import '../bottomNav/bottomNav.dart';
// TODO: Ensure you have a Login screen widget and import it here, for example:
// import 'login_screen.dart'; 

// Placeholder for your Login widget if not imported - replace with your actual Login widget
class Login extends StatelessWidget {
  const Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: const Center(child: Text("Login Screen")),
    );
  }
}

class SplashServices {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void checkAuthentication(BuildContext context) {
    final User? user = _auth.currentUser;

    if (user != null) {
      Timer(const Duration(seconds: 3), () {
        // Check if the widget is still mounted before navigating
        if (Navigator.of(context).mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => Bottombar()), // Assuming Bottombar is correctly imported
          );
        }
      });
    } else {
      Timer(const Duration(seconds: 3), () {
        // Check if the widget is still mounted before navigating
        if (Navigator.of(context).mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Login()), // Uses the placeholder Login widget
          );
        }
      });
    }
  }
}
