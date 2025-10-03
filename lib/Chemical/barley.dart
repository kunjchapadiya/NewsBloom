import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Barley extends StatelessWidget {
  const Barley({super.key});

  // Moved list to be a class member
  final List<Map<String, String>> barleyChemicals = const [
    {
      'name': 'Tebuconazole',
      'quantity': '300 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Early Growth',
      'sprayInstructions': 'Mix with 150 liters of water and spray evenly',
    },
    {
      'name': 'Fenpropidin',
      'quantity': '400 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Tillering Stage',
      'sprayInstructions': 'Mix with 200 liters of water and spray thoroughly',
    },
    {
      'name': 'Prothioconazole',
      'quantity': '250 ml/acre',
      'rating': '★★★★★',
      'timeToUse': 'Stem Elongation',
      'sprayInstructions': 'Dilute with 150 liters of water and spray evenly',
    },
    {
      'name': 'Chlorothalonil',
      'quantity': '500 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Flag Leaf Emergence',
      'sprayInstructions': 'Mix with 200 liters of water and apply evenly',
    },
    {
      'name': 'Cyproconazole',
      'quantity': '300 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Heading Stage',
      'sprayInstructions': 'Mix with 100 liters of water and spray uniformly',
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
            SizedBox(height: MediaQuery.of(context).size.height*0.05,), // Adjusted height
            Row(
              children: [
                SizedBox(width: MediaQuery.of(context).size.width * 0.01,),
                IconButton(onPressed: (){
                  Navigator.pop(context);
                }, icon: Icon(Icons.arrow_back_ios_new), color: Colors.black),
                Container(
                      child: const Text('Barley 🌾', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
                ),
              ],
            ), // Comma added here
            Container(
              width: MediaQuery.of(context).size.width,
              // This might still be large combined with other elements
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: barleyChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: barleyChemicals[index]['name']!,
                        quantity: barleyChemicals[index]['quantity']!,
                        rating: barleyChemicals[index]['rating']!,
                        timeToUse: barleyChemicals[index]['timeToUse']!,
                        sprayInstructions: barleyChemicals[index]['sprayInstructions']!,
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
