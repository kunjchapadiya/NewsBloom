import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Maize extends StatelessWidget {
   Maize({super.key});

  // Moved list to be a class member
  // 🌽 Maize
  List<Map<String, String>> maizeChemicals = [
    {
      'name': 'Atrazine',
      'quantity': '1 liter/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Pre-emergence',
      'sprayInstructions': 'Mix with 200 liters of water and spray on moist soil',
    },
    {
      'name': 'Lambda-Cyhalothrin',
      'quantity': '500 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Vegetative Growth',
      'sprayInstructions': 'Dilute in 150 liters of water; apply during the evening',
    },
    {
      'name': 'Chlorantraniliprole',
      'quantity': '0.4 liters/acre',
      'rating': '★★★★★',
      'timeToUse': 'Tasseling Stage',
      'sprayInstructions': 'Mix with 120 liters of water; apply uniformly',
    },
    {
      'name': 'Propiconazole',
      'quantity': '200 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Grain Filling',
      'sprayInstructions': 'Mix thoroughly with 100 liters of water; spray during the morning',
    },
    {
      'name': 'Tebuconazole',
      'quantity': '400 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Post Flowering',
      'sprayInstructions': 'Mix with 150 liters of water and spray evenly',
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
                  child: const Text('Maize 🌽', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: maizeChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: maizeChemicals[index]['name']!,
                        quantity: maizeChemicals[index]['quantity']!,
                        rating: maizeChemicals[index]['rating']!,
                        timeToUse: maizeChemicals[index]['timeToUse']!,
                        sprayInstructions: maizeChemicals[index]['sprayInstructions']!,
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
