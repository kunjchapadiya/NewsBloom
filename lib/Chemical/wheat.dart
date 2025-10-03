import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Wheat extends StatelessWidget {
   Wheat({super.key});

  // Moved list to be a class member








// 🌾 Wheat
  List<Map<String, String>> wheatChemicals = [
    {
      'name': 'Isoproturon',
      'quantity': '800 g/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Pre-emergence',
      'sprayInstructions': 'Mix with 200 liters of water and apply before weeds appear',
    },
    {
      'name': '2,4-D Sodium Salt',
      'quantity': '500 g/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Tillering Stage',
      'sprayInstructions': 'Mix with 150 liters of water; spray uniformly',
    },
    {
      'name': 'Propiconazole',
      'quantity': '250 ml/acre',
      'rating': '★★★★★',
      'timeToUse': 'Flowering Stage',
      'sprayInstructions': 'Mix with 100 liters of water and spray in morning',
    },
    {
      'name': 'Carbendazim',
      'quantity': '500 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Grain Filling',
      'sprayInstructions': 'Mix with 150 liters of water and apply evenly',
    },
    {
      'name': 'Imidacloprid',
      'quantity': '100 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Early Growth',
      'sprayInstructions': 'Dilute with 200 liters of water and spray evenly',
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
                  child: const Text('Wheat 🌾', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: wheatChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: wheatChemicals[index]['name']!,
                        quantity: wheatChemicals[index]['quantity']!,
                        rating: wheatChemicals[index]['rating']!,
                        timeToUse: wheatChemicals[index]['timeToUse']!,
                        sprayInstructions: wheatChemicals[index]['sprayInstructions']!,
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
