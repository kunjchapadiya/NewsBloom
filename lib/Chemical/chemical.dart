import 'package:dronacharya/Chemical/barley.dart';
import 'package:dronacharya/Chemical/coffee.dart';
import 'package:dronacharya/Chemical/cottotn.dart';
import 'package:dronacharya/Chemical/groundnut.dart';
import 'package:dronacharya/Chemical/maize.dart';
import 'package:dronacharya/Chemical/pulses.dart';
import 'package:dronacharya/Chemical/rice.dart';
import 'package:dronacharya/Chemical/spices.dart';
import 'package:dronacharya/Chemical/sugarcane.dart';
import 'package:dronacharya/Chemical/tea.dart';
import 'package:dronacharya/Chemical/wheat.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Chemical extends StatefulWidget {
  @override
  State<Chemical> createState() => _ChemicalState();
}

class _ChemicalState extends State<Chemical> {
  List<Map<String, dynamic>> crops = [
    {'img': 'assets/image/barley.png', 'title': 'Barley' },
    {'img': 'assets/image/coffee.png', 'title': 'Coffee'},
    {'img': 'assets/image/cotton.png', 'title': 'Cotton'},
    {'img': 'assets/image/groundnut.png', 'title': 'Groundnut'},
    {'img': 'assets/image/corn.png', 'title': 'Maize'},
    {'img': 'assets/image/pulses.png', 'title': 'Pulses'},
    {'img': 'assets/image/rice.png', 'title': 'Rice'},
    {'img': 'assets/image/spices.png', 'title': 'Spices'},
    {'img': 'assets/image/sugarcane.png', 'title': 'Sugarcane'},
    {'img': 'assets/image/tea.png', 'title': 'Tea'},
    {'img': 'assets/image/wheat.png', 'title': 'Wheat'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.green,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'DronAcharya',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            InkWell(
              child:Icon(Icons.notifications, color: Colors.white),
              onTap: (){},
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            shrinkWrap: true, // 👈 Important
            physics: NeverScrollableScrollPhysics(), // 👈 Disable inner scroll
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemCount: crops.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  if (crops[index]['title'] == 'Barley') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Barley()),
                    );
                  }
                  else if (crops[index]['title'] == 'Coffee') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Coffee()),
                    );
                  }
                  else if (crops[index]['title'] == 'Cotton') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Cotton()),
                    );
                  }
                  else if (crops[index]['title'] == 'Groundnut') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => GroundNut()),
                    );
                    }
                  else if (crops[index]['title'] == 'Maize') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Maize()),
                    );
                  }
                  else if (crops[index]['title'] == 'Pulses') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Pulses()),
                    );

                  }
                  else if (crops[index]['title'] == 'Rice') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Rice()),
                    );
                  }
                  else if (crops[index]['title'] == 'Spices') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Spices()),
                    );
                  }
                  else if (crops[index]['title'] == 'Sugarcane') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SugarCane()),
                    );
                  }
                  else if (crops[index]['title'] == 'Tea') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Tea()),
                    );
                  }
                  else if (crops[index]['title'] == 'Wheat') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Wheat()),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(crops[index]['img']),
                        ),
                      ),
                      Text(
                        crops[index]['title'],
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
