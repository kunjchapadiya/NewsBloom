import 'package:dronacharya/Authentication/forgotPassword.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../bottomNav/bottomNav.dart';
import 'Signup.dart';
import 'loginWithPhoneNumber.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formField = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final auth = FirebaseAuth.instance;

  void login() {
    auth.signInWithEmailAndPassword(
      email: usernameController.text.trim(),
      password: passwordController.text.trim(),
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Form(
          key: _formField,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Login", style: TextStyle(fontSize: 30, color: Colors.green)),
              SizedBox(height: 20),

              // Email Box
              SizedBox(
                width: 300,
                child: TextFormField(
                  controller: usernameController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) =>
                  value == null || value.isEmpty ? "Please enter email" : null,
                  decoration: InputDecoration(
                    hintText: "Enter Email",
                    prefixIcon: Icon(Icons.mail),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              // Password Box
              SizedBox(
                width: 300,
                child: TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  obscuringCharacter: '*',
                  validator: (value) =>
                  value == null || value.isEmpty ? "Please enter password" : null,
                  decoration: InputDecoration(
                    hintText: "Enter Password",
                    prefixIcon: Icon(Icons.password),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Login Button
              InkWell(
                onTap: () async {
                  if (_formField.currentState!.validate()) {
                    try {
                      await auth.signInWithEmailAndPassword(
                        email: usernameController.text.trim(),
                        password: passwordController.text.trim(),
                      );
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Bottombar()),
                      );
                    } on FirebaseAuthException catch (e) {
                      String message = "";
                      if (e.code == 'user-not-found') {
                        message = "No user found with this email.";
                      } else if (e.code == 'wrong-password') {
                        message = "Incorrect password.";
                      } else if (e.code == 'invalid-email') {
                        message = "Invalid email address.";
                      } else {
                        message = e.message ?? "Login failed.";
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(message)),
                      );
                    }
                  }
                },
                child: Container(
                  width: 200,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.green,
                  ),
                  child: Center(
                    child: Text('Login',
                        style: TextStyle(fontSize: 25, color: Colors.white)),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Create Account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?",
                      style: TextStyle(fontSize: 16, color: Colors.black)),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    child: Text('Sign up',
                        style: TextStyle(fontSize: 18, color: Colors.green)),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // Forgot Password
              InkWell(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => ForgotPassword()));
                },
                child: Text("Forgot Password?",
                    style: TextStyle(fontSize: 16, color: Colors.red)),
              ),
              SizedBox(height: 10),

              // Phone Login
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 68.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LoginWithPhoneNumber()));
                  },
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(width: 1, color: Colors.black),
                    ),
                    child: Center(
                      child: Text("Login with Phone",
                          style: TextStyle(fontSize: 20, color: Colors.black)),
                    ),
                  ),
                ),
              ),

              // Google Login
              SizedBox(height: 10),

            ],
          ),
        ),
      ),
    );
  }
}
