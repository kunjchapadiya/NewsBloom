import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Rice extends StatelessWidget {
   Rice({super.key});

  // Moved list to be a class member
   // 🌾 Rice
   List<Map<String, String>> riceChemicals = [
     {
       'name': 'Tricyclazole',
       'quantity': '300 g/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Tillering Stage',
       'sprayInstructions': 'Mix with 200 liters of water and spray evenly',
     },
     {
       'name': 'Carbendazim',
       'quantity': '500 ml/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Panicle Initiation',
       'sprayInstructions': 'Mix with 150 liters of water and spray during the morning',
     },
     {
       'name': 'Buprofezin',
       'quantity': '1 liter/acre',
       'rating': '★★★★★',
       'timeToUse': 'Vegetative Growth',
       'sprayInstructions': 'Dilute with 100 liters of water and spray evenly',
     },
     {
       'name': 'Imidacloprid',
       'quantity': '50 ml/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Booting Stage',
       'sprayInstructions': 'Mix with 200 liters of water and apply evenly',
     },
     {
       'name': 'Propiconazole',
       'quantity': '200 ml/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Grain Filling',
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
                  child: const Text('Rice 🍚', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: riceChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: riceChemicals[index]['name']!,
                        quantity: riceChemicals[index]['quantity']!,
                        rating: riceChemicals[index]['rating']!,
                        timeToUse: riceChemicals[index]['timeToUse']!,
                        sprayInstructions: riceChemicals[index]['sprayInstructions']!,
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
