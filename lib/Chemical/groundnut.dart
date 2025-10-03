import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class GroundNut extends StatelessWidget {
   GroundNut({super.key});

  // Moved list to be a class member
  // 🥜 Groundnut
  List<Map<String, String>> groundnutChemicals = [
    {
      'name': 'Mancozeb',
      'quantity': '1 kg/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Early Vegetative Stage',
      'sprayInstructions': 'Mix with 200 liters of water and spray uniformly',
    },
    {
      'name': 'Hexaconazole',
      'quantity': '200 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Pegging Stage',
      'sprayInstructions': 'Mix with 150 liters of water and apply during the evening',
    },
    {
      'name': 'Imidacloprid',
      'quantity': '50 ml/acre',
      'rating': '★★★★★',
      'timeToUse': 'Flowering Stage',
      'sprayInstructions': 'Dilute with 100 liters of water and spray evenly',
    },
    {
      'name': 'Chlorpyrifos',
      'quantity': '500 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Pod Formation Stage',
      'sprayInstructions': 'Mix with 200 liters of water; apply uniformly',
    },
    {
      'name': 'Tebuconazole',
      'quantity': '250 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Maturity Stage',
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
                  child: const Text('Groundnut 🥜', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: groundnutChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: groundnutChemicals[index]['name']!,
                        quantity: groundnutChemicals[index]['quantity']!,
                        rating: groundnutChemicals[index]['rating']!,
                        timeToUse: groundnutChemicals[index]['timeToUse']!,
                        sprayInstructions: groundnutChemicals[index]['sprayInstructions']!,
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
