import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class SugarCane extends StatelessWidget {
   SugarCane({super.key});

  // Moved list to be a class member
   // 🌴 Sugarcane
   List<Map<String, String>> sugarcaneChemicals = [
     {
       'name': 'Atrazine',
       'quantity': '1 kg/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Pre-emergence',
       'sprayInstructions': 'Mix with 200 liters of water and apply on moist soil',
     },
     {
       'name': 'Imidacloprid',
       'quantity': '150 ml/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Early Growth',
       'sprayInstructions': 'Mix with 200 liters of water and spray evenly',
     },
     {
       'name': 'Chlorpyrifos',
       'quantity': '1 liter/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Vegetative Growth',
       'sprayInstructions': 'Dilute with 150 liters of water and spray during evening',
     },
     {
       'name': 'Metiram',
       'quantity': '1 kg/acre',
       'rating': '★★★★★',
       'timeToUse': 'Tillering Stage',
       'sprayInstructions': 'Mix with 200 liters of water and spray evenly',
     },
     {
       'name': 'Tebuconazole',
       'quantity': '300 ml/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Disease Infestation',
       'sprayInstructions': 'Dilute with 150 liters of water and apply evenly',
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
                  child: const Text('Sugarcane 🌴', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: sugarcaneChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: sugarcaneChemicals[index]['name']!,
                        quantity: sugarcaneChemicals[index]['quantity']!,
                        rating: sugarcaneChemicals[index]['rating']!,
                        timeToUse: sugarcaneChemicals[index]['timeToUse']!,
                        sprayInstructions: sugarcaneChemicals[index]['sprayInstructions']!,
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
