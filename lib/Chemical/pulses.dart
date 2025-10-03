import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Pulses extends StatelessWidget {
   Pulses({super.key});

  // Moved list to be a class member
   // 🌱 Pulses
   List<Map<String, String>> pulsesChemicals = [
     {
       'name': 'Chlorothalonil',
       'quantity': '400 g/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Vegetative Stage',
       'sprayInstructions': 'Mix with 150 liters of water and spray uniformly',
     },
     {
       'name': 'Dimethoate',
       'quantity': '500 ml/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Flowering Stage',
       'sprayInstructions': 'Mix with 200 liters of water and apply early morning',
     },
     {
       'name': 'Carbendazim',
       'quantity': '1 liter/acre',
       'rating': '★★★★★',
       'timeToUse': 'Pod Formation',
       'sprayInstructions': 'Dilute with 100 liters of water and spray thoroughly',
     },
     {
       'name': 'Imidacloprid',
       'quantity': '100 ml/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Early Growth',
       'sprayInstructions': 'Mix with 150 liters of water and spray evenly',
     },
     {
       'name': 'Thiophanate-methyl',
       'quantity': '300 g/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Grain Development',
       'sprayInstructions': 'Mix thoroughly with water and apply uniformly',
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
                  child: const Text('Pulses 🌱', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: pulsesChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: pulsesChemicals[index]['name']!,
                        quantity: pulsesChemicals[index]['quantity']!,
                        rating: pulsesChemicals[index]['rating']!,
                        timeToUse: pulsesChemicals[index]['timeToUse']!,
                        sprayInstructions: pulsesChemicals[index]['sprayInstructions']!,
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
