import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Cotton extends StatelessWidget {
   Cotton({super.key});

  // Moved list to be a class member
  List<Map<String, String>> cottonChemicals = [
    {
      'name': 'Imidacloprid',
      'quantity': '50 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Early Growth',
      'sprayInstructions': 'Mix with 200 liters of water and spray evenly',
    },
    {
      'name': 'Chlorpyrifos',
      'quantity': '500 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Vegetative Stage',
      'sprayInstructions': 'Dilute with 150 liters of water and spray during the morning',
    },
    {
      'name': 'Spinosad',
      'quantity': '75 ml/acre',
      'rating': '★★★★★',
      'timeToUse': 'Flowering Stage',
      'sprayInstructions': 'Mix with 120 liters of water and apply uniformly',
    },
    {
      'name': 'Fenvalerate',
      'quantity': '200 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Boll Development',
      'sprayInstructions': 'Mix with 150 liters of water and spray during the evening',
    },
    {
      'name': 'Propiconazole',
      'quantity': '200 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Late Growth',
      'sprayInstructions': 'Mix with 100 liters of water and spray evenly',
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
                  child: const Text('Cotton ☁️', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: cottonChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: cottonChemicals[index]['name']!,
                        quantity: cottonChemicals[index]['quantity']!,
                        rating: cottonChemicals[index]['rating']!,
                        timeToUse: cottonChemicals[index]['timeToUse']!,
                        sprayInstructions: cottonChemicals[index]['sprayInstructions']!,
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
