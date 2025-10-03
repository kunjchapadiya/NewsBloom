import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Coffee extends StatelessWidget {
   Coffee({super.key});

  // Moved list to be a class member
  List<Map<String, String>> coffeeChemicals = [
    {
      'name': 'Copper Oxychloride',
      'quantity': '3 kg/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Pre-Monsoon',
      'sprayInstructions': 'Mix with 200 liters of water; spray evenly over the foliage',
    },
    {
      'name': 'Hexaconazole',
      'quantity': '500 ml/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Flowering Stage',
      'sprayInstructions': 'Dilute in 200 liters of water and apply uniformly',
    },
    {
      'name': 'Chlorpyrifos',
      'quantity': '1 liter/acre',
      'rating': '★★★★★',
      'timeToUse': 'Pest Outbreak',
      'sprayInstructions': 'Mix with 200 liters of water and spray on affected areas',
    },
    {
      'name': 'Propiconazole',
      'quantity': '250 ml/acre',
      'rating': '★★★★☆',
      'timeToUse': 'Post-Monsoon',
      'sprayInstructions': 'Mix with 150 liters of water and apply uniformly on leaves',
    },
    {
      'name': 'Bordeaux Mixture',
      'quantity': '5 kg/acre',
      'rating': '★★★☆☆',
      'timeToUse': 'Disease Management',
      'sprayInstructions': 'Mix thoroughly with water; spray on stems and leaves',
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
                  child: const Text('Coffee 🫘', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: coffeeChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: coffeeChemicals[index]['name']!,
                        quantity: coffeeChemicals[index]['quantity']!,
                        rating: coffeeChemicals[index]['rating']!,
                        timeToUse: coffeeChemicals[index]['timeToUse']!,
                        sprayInstructions: coffeeChemicals[index]['sprayInstructions']!,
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
