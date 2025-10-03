import 'package:accordion/accordion.dart';
import 'package:custom_accordion/custom_accordion.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dronacharya/UIcomponent/customwidget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../Authentication/login.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<String> _images = ['slider 2.jpg', 'slider 3.jpg', 'slider 4.jpg'];

  // Stats from Firestore
  int totalFarmers = 0;
  int totalLocations = 0;
  int totalAcres = 0;
  int totalMoUs = 0;

  @override
  void initState() {
    super.initState();
    _fetchStats();
  }

  Future<void> _fetchStats() async {
    try {
      // 1. Farmers count (users collection)
      var usersSnapshot = await FirebaseFirestore.instance
          .collection("users")
          .get();
      totalFarmers = usersSnapshot.docs.length;

      // 2. Collect cities + acres from users
      Set<String> uniqueCities = {};
      int acresSumUsers = 0;
      for (var doc in usersSnapshot.docs) {
        var data = doc.data();
        if (data.containsKey("city")) {
          uniqueCities.add(data["city"]);
        }
        if (data.containsKey("farmAcres")) {
          acresSumUsers += int.tryParse(data["farmAcres"].toString()) ?? 0;
        }
      }

      // 3. Bookings stats
      var bookingSnapshot = await FirebaseFirestore.instance
          .collection("bookings")
          .get();

      totalMoUs = bookingSnapshot.docs.length;

      // ✅ Collect acres + cities from bookings
      int acresSumBookings = 0;
      for (var doc in bookingSnapshot.docs) {
        var data = doc.data();
        if (data.containsKey("city")) {
          uniqueCities.add(data["city"]); // add booking city
        }
        if (data.containsKey("farmSize")) {
          acresSumBookings += int.tryParse(data["farmSize"].toString()) ?? 0;
        }
      }

      // 🔹 Final totals
      totalAcres = acresSumUsers + acresSumBookings;
      totalLocations = uniqueCities.length;

      setState(() {});
    } catch (e) {
      print("Error fetching stats: $e");
    }
  }

  final List<String> _whyBest = [
    "🌿 As a place for all agriculture needs, We provides the technological solution for spraying fertilizers.",
    "🌿 The technological innovation consumes less time to spray than usual.",
    "🌿 DronAcharya drone spray service offers various advantages to achieve the goal.",
    "🌿 We ensure our spraying service confirms better results.",
  ];

  final List<Map<String, dynamic>> _ourVision = [
    {
      'title': 'Modern Technology',
      'img': 'vision1.jpg',
      'description':
          "Existing technologies such as autonomous vehicles, artificial intelligence and machine vision could be adapted to the modern agricultural domain...",
    },
    {
      'title': 'Feed Healthy Food To The World',
      'img': 'vision2.jpg',
      'description':
          "Healthy eating can't be achieved without eating garden-fresh fruits and vegetables...",
    },
    {
      'title': 'Advanced Technology for Precision Farming',
      'img': 'vision3.jpg',
      'description':
          "As advanced technologies like Automation and AI will change agriculture, Drone technology enables farmers...",
    },
  ];

  final List<Map<String, dynamic>> _services = [
    {
      'img': 'icon1.png',
      'title': 'Fertilizer',
      'details':
          'Our drone spray service uses only 70% of fertilizer for farming. Hence, it does not cause any side effects on the plants.',
    },
    {
      'img': 'icon2.png',
      'title': 'Water Spraying',
      'details':
          'We spray 12 liters of water to the agricultural land. It consumes less water spraying than any other power spraying.',
    },
    {
      'img': 'icon3.png',
      'title': 'Time Efficient',
      'details':
          "It just takes 15 minutes to spray the fertilizer and water. So, the farmers don't have to spend more time in the hot summer.",
    },
    {
      'img': 'icon4.png',
      'title': 'Plants Safety',
      'details':
          'By following our drone spray service, plants will never get spoiled or damaged. Because we used to spray at the right level.',
    },
  ];

  final List<Map<String, String>> faqList = [
  {
  "question": "What is Dronacharya?",
  "answer":
  "Dronacharya provides drone-based spraying solutions for farmers, helping save time, water, and chemicals."
  },
  {
  "question": "What crops can drones spray on?",
  "answer":
  "Our drones can spray on a variety of crops such as wheat, rice, cotton, sugarcane, and more."
  },
  {
  "question": "What are the benefits of drone spraying?",
  "answer":
  "Faster spraying, reduced chemical usage, safe for farmers (no direct chemical exposure), and uniform coverage."
  },
  {
  "question": "How much area can one drone spray in a day?",
  "answer":
  "On average, a drone can cover 25–30 acres per day depending on the crop and terrain."
  },
  {
  "question": "How do I make payments?",
  "answer":
  "Payments can be made online via UPI, debit/credit card, or in-app wallet."
  },
  {
  "question": "Who operates the drones?",
  "answer": "Certified and trained drone pilots handle all operations."
  },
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
              child: Icon(Icons.notifications, color: Colors.white),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width - 20,
                height: 300,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: 300,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 1.0,
                    ),
                    items: _images.map((imgPath) {
                      return UIComponent.customImage(
                        img: imgPath,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            // Counter Container
            SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width - 20,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  SizedBox(height: 15),
                  Text(
                    'We are an Expert in this field',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'We strive hard for the farming community to make the production process more profitable.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.black),
                  ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildCounter(
                        0,
                        totalFarmers.toString(),
                        "Farmers",
                        Colors.red,
                      ),
                      _buildCounter(
                        1,
                        totalMoUs.toString(),
                        "Services",
                        Colors.orange,
                      ),
                      _buildCounter(
                        2,
                        totalLocations.toString(),
                        "Locations",
                        Colors.blue,
                      ),
                      _buildCounter(
                        3,
                        totalAcres.toString(),
                        "Acres",
                        Colors.green,
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),

            // Why we are the best
            SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width - 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width - 20,
                    child: Text(
                      'Our Speciality',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Divider(
                    thickness: 2,
                    indent: 100,
                    endIndent: 100,
                    color: Colors.green,
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: _whyBest.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: MediaQuery.of(context).size.width - 40,
                              child: UIComponent.CustomeText(
                                text: _whyBest[index],
                                color: Colors.black,
                                fontweight: FontWeight.normal,
                                fontSize: 18,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Our Vision title
            SizedBox(height: 20),
            Container(
              width: MediaQuery.of(context).size.width - 20,
              child: Text(
                'Our Vision',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Divider(
              thickness: 2,
              indent: 130,
              endIndent: 130,
              color: Colors.green,
            ),
            SizedBox(height: 20),

            //our vision content
            Container(
              width: MediaQuery.of(context).size.width - 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListView.builder(
                shrinkWrap:
                    true, // 🔥 makes ListView take only the needed height
                physics:
                    NeverScrollableScrollPhysics(), // 🔥 disables its own scroll
                itemBuilder: (context, index) {
                  return Container(
                    width: MediaQuery.of(context).size.width - 40,
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          _ourVision[index]['title'],
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                          ), // left + right padding
                          child: Text(
                            _ourVision[index]['description'],
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.normal,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),

                        SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: UIComponent.customImage(
                            img: _ourVision[index]['img'],
                            fit: BoxFit.cover,
                            width: 300,
                            height: 200,
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  );
                },
                itemCount: 3,
              ),
            ),

            // Explore the Services We Offer - title
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Explore the Services We Offer",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 36,
                  color: Colors.green,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),

            // Explore the Services We Offer - body
            GridView.builder(
              shrinkWrap: true,
              physics:
                  NeverScrollableScrollPhysics(), // ✅ avoid nested scroll conflicts
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 0.75, // smaller ratio avoids overflow
              ),
              itemCount: _services.length,
              itemBuilder: (context, index) {
                return Container(
                  width: MediaQuery.of(context).size.width - 20,
                  child: Card(
                    elevation: 5,
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          UIComponent.customImage(
                            img: _services[index]['img'],
                            width: 70,
                          ),
                          SizedBox(height: 8),
                          Text(
                            _services[index]['title'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 6),
                          Expanded(
                            child: Text(
                              _services[index]['details'],
                              style: TextStyle(fontSize: 14),
                              textAlign: TextAlign.justify,
                              softWrap: true,
                              // overflow: TextOverflow.fade,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            Accordion(
              headerBackgroundColor: Colors.white, // ✅ default header background
              headerBackgroundColorOpened: Colors.green, // ✅ when expanded
              contentBackgroundColor: Colors.white, // ✅ content background
              headerBorderColor: Colors.green, // border when collapsed
              headerBorderColorOpened: Colors.green, // border when opened
              headerBorderWidth: 1,
              headerPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              children: faqList.map((item) {
                return AccordionSection(
                  header: Text(
                    item['question']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // ✅ make text green
                    ),
                  ),
                  content: Text(
                    item['answer']!,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                );
              }).toList(),
            ),

            // tagline
            Row(
              children: [
                SizedBox(width: MediaQuery.of(context).size.width * 0.05),
                Text(
                  "Stay Healthy",
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: MediaQuery.of(context).size.width * 0.05),
                Text(
                  "Stay Fresh ❤️",
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 50),
            Container(
              child: Stack(
                children: [
                  Container(
                    child: UIComponent.customImage(
                      img: 'whiteox-hm-sec3-bg.png',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCounter(int index, String subtitle, String title, Color color) {
  // List of actual icons (not strings)
  List<IconData> iconData = [
    Icons.person, // total farmers
    Icons.agriculture, // total acres
    Icons.business_sharp, // total MoUs
    Icons.landscape, // total locations
  ];

  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      CircleAvatar(
        radius: 30,
        backgroundColor: color,
        child: Icon(
          iconData[index], // pick icon by index
          color: Colors.white,
          size: 30,
        ),
      ),
      const SizedBox(height: 10),
      Text(title, style: const TextStyle(color: Colors.black, fontSize: 20)),
      Text(
        subtitle,
        style: const TextStyle(color: Colors.black54, fontSize: 16),
      ),
    ],
  );
}
