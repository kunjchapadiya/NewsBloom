import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Spices extends StatelessWidget {
   Spices({super.key});

  // Moved list to be a class member
   // 🌶 Spices
   List<Map<String, String>> spicesChemicals = [
     {
       'name': 'Copper Oxychloride',
       'quantity': '2 kg/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Early Growth',
       'sprayInstructions': 'Mix with 200 liters of water and apply uniformly',
     },
     {
       'name': 'Difenoconazole',
       'quantity': '300 ml/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Vegetative Stage',
       'sprayInstructions': 'Mix with 100 liters of water and spray in the evening',
     },
     {
       'name': 'Hexaconazole',
       'quantity': '400 ml/acre',
       'rating': '★★★★★',
       'timeToUse': 'Flowering Stage',
       'sprayInstructions': 'Mix with 150 liters of water; spray evenly',
     },
     {
       'name': 'Emamectin Benzoate',
       'quantity': '200 g/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Pest Infestation',
       'sprayInstructions': 'Dilute in 150 liters of water and spray directly on affected plants',
     },
     {
       'name': 'Mancozeb',
       'quantity': '2 kg/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Disease Outbreak',
       'sprayInstructions': 'Mix with 200 liters of water and spray evenly',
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
                  child: const Text('Spices 🌶️', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: spicesChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: spicesChemicals[index]['name']!,
                        quantity: spicesChemicals[index]['quantity']!,
                        rating: spicesChemicals[index]['rating']!,
                        timeToUse: spicesChemicals[index]['timeToUse']!,
                        sprayInstructions: spicesChemicals[index]['sprayInstructions']!,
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
