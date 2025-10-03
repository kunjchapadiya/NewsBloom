import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ChemicalInfoCard extends StatelessWidget {
  final String name;
  final String quantity;
  final String rating;
  final String timeToUse;
  final String sprayInstructions;

  const ChemicalInfoCard({
    super.key,
    required this.name,
    required this.quantity,
    required this.rating,
    required this.timeToUse,
    required this.sprayInstructions,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Chemical name
              Row(
                children: [
                  const Icon(Icons.science, color: Colors.green, size: 28),
                  const SizedBox(width: 10),
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const Divider(height: 20, thickness: 1),

              // Quantity
              Row(
                children: [
                  const Icon(Icons.scale, color: Colors.blue),
                  const SizedBox(width: 10),
                  Text(
                    "Quantity: $quantity",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Rating
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 10),
                  Text(
                    "Result Rating: $rating",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Time to use
              Row(
                children: [
                  const Icon(Icons.access_time, color: Colors.deepOrange),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Time to Use: $timeToUse",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Spray instructions
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(FontAwesomeIcons.sprayCan, color: Colors.teal),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "How to Spray: $sprayInstructions",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
