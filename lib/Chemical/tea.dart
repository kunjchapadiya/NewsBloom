import 'package:dronacharya/Chemical/chemical%20card.dart';
import 'package:flutter/material.dart';


class Tea extends StatelessWidget {
   Tea({super.key});

  // Moved list to be a class member
   // 🍃 Tea
   List<Map<String, String>> teaChemicals = [
     {
       'name': 'Mancozeb',
       'quantity': '1.5 kg/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Early Growth',
       'sprayInstructions': 'Mix with 200 liters of water and apply evenly',
     },
     {
       'name': 'Chlorpyrifos',
       'quantity': '800 ml/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Pest Infestation',
       'sprayInstructions': 'Mix with 150 liters of water and spray thoroughly',
     },
     {
       'name': 'Copper Oxychloride',
       'quantity': '2 kg/acre',
       'rating': '★★★★★',
       'timeToUse': 'Rainy Season',
       'sprayInstructions': 'Mix with 200 liters of water; apply on leaves and stems',
     },
     {
       'name': 'Hexaconazole',
       'quantity': '250 ml/acre',
       'rating': '★★★★☆',
       'timeToUse': 'Leaf Flush Stage',
       'sprayInstructions': 'Dilute with 100 liters of water and spray evenly',
     },
     {
       'name': 'Emamectin Benzoate',
       'quantity': '200 g/acre',
       'rating': '★★★☆☆',
       'timeToUse': 'Insect Attack',
       'sprayInstructions': 'Mix with 150 liters of water; spray on affected areas',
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
                  child: const Text('Tea ☕', style: TextStyle(fontSize: 30, color: Colors.black, fontWeight: FontWeight.bold),),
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
                  itemCount: teaChemicals.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0), // Added vertical padding for spacing between cards
                      child: ChemicalInfoCard(
                        name: teaChemicals[index]['name']!,
                        quantity: teaChemicals[index]['quantity']!,
                        rating: teaChemicals[index]['rating']!,
                        timeToUse: teaChemicals[index]['timeToUse']!,
                        sprayInstructions: teaChemicals[index]['sprayInstructions']!,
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
