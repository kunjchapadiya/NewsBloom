import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import '../Authentication/login.dart'; // Import the Login screen

Future<List<Map<String, dynamic>>> fetchUserBookings() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return [];
  final bookingsSnapshot = await FirebaseFirestore.instance
      .collection('bookings')
      .where('userId', isEqualTo: user.uid)
      .get();
  return bookingsSnapshot.docs.map((doc) {
    final data = doc.data();
    return {
      'bookingId': doc.id,
      'date': data['date'],
      'farmSize': data['farmSize'],
      'farmLocation': data['farmLocation'],
      'chemicalQuantity': data['chemicalQuantity'],
      'crop': data['crop'],
      'chemical': data['chemical'],
    };
  }).toList();
}

class MyOrders extends StatefulWidget {
  const MyOrders({super.key});

  @override
  State<MyOrders> createState() => _MyOrdersState();
}

class _MyOrdersState extends State<MyOrders> {
  String? _userId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserId();
  }

  Future<void> _fetchUserId() async {
    User? currentUser = FirebaseAuth.instance.currentUser;
    if (mounted) {
      setState(() {
        _userId = currentUser?.uid;
        _isLoading = false;
      });
    }
  }

  // Helper method to build detail rows
  Widget _buildOrderDetailRow({
    required IconData icon,
    required String label,
    required String value,
    bool isExpanded = false, // Keep this for potentially long location strings
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).primaryColorDark, size: 22),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 6),
          if (isExpanded)
            Expanded(
              child: Text(
                value,
                style: const TextStyle(fontSize: 16),
                softWrap: true,
              ),
            )
          else
            Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('My Orders', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.green,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_userId == null) {
      // User not logged in UI (remains the same)
      return Scaffold(
        appBar: AppBar(
          title: const Text('My Orders', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.green,
          iconTheme: const IconThemeData(color: Colors.white),
          automaticallyImplyLeading: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'You need to be logged in to view your orders.',
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                      (Route<dynamic> route) => false,
                    );
                  },
                  child: const Text(
                    'Go to Login',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
        body: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
            .collection("bookings")
            .where("email", isEqualTo: FirebaseAuth.instance.currentUser!.email)
            .orderBy("createdAt", descending: true) // ✅ spray date
            .snapshots(),  // ✅ comma instead of semicolon
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  "Error fetching orders: ${snapshot.error}",
                  style: const TextStyle(fontSize: 16, color: Colors.red),
                ),
              );
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text(
                  "No orders found.",
                  style: TextStyle(fontSize: 20, color: Colors.black54),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                var orderDoc = snapshot.data!.docs[index];
                var orderData = orderDoc.data() as Map<String, dynamic>;

                String bookingId = orderData['bookingId']?.toString() ?? "N/A";
                String farmSize = orderData['farmSize']?.toString() ?? "N/A";
                String farmLocation =
                    orderData['farmLocation']?.toString() ??
                        orderData['location']?.toString() ??
                        "N/A";
                String crops = orderData['crops']?.toString() ?? "N/A";
                String fertilizerName =
                    orderData['fertilizerName']?.toString() ??
                        orderData['chemicalName']?.toString() ??
                        "N/A";
                String chemicalQuantity =
                    orderData['chemicalQuantity']?.toString() ??
                        orderData['chemicalQty']?.toString() ??
                        "N/A";

                String formattedDate = "N/A";
                if (orderData['date'] is Timestamp) {
                  DateTime bookingDateTime = (orderData['date'] as Timestamp).toDate();
                  formattedDate =
                      DateFormat('dd MMM yyyy, hh:mm a').format(bookingDateTime);
                } else if (orderData['sprayDate'] is Timestamp) {
                  DateTime bookingDateTime =
                  (orderData['sprayDate'] as Timestamp).toDate();
                  formattedDate =
                      DateFormat('dd MMM yyyy, hh:mm a').format(bookingDateTime);
                }

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Booking ID: $bookingId",
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        Text(
                          "Date: $formattedDate",
                          style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                        ),
                        const Divider(height: 20, thickness: 0.8),

                        _buildOrderDetailRow(
                          icon: Icons.confirmation_number_outlined,
                          label: "Booking ID:",
                          value: bookingId,
                        ),
                        _buildOrderDetailRow(
                          icon: Icons.landscape_outlined,
                          label: "Farm Size:",
                          value: farmSize,
                        ),
                        _buildOrderDetailRow(
                          icon: Icons.location_on_outlined,
                          label: "Farm Location:",
                          value: farmLocation,
                          isExpanded: true,
                        ),
                        _buildOrderDetailRow(
                          icon: Icons.grass_outlined,
                          label: "Crops:",
                          value: crops,
                        ),
                        _buildOrderDetailRow(
                          icon: Icons.science_outlined,
                          label: "Fertilizer:",
                          value: fertilizerName,
                        ),
                        _buildOrderDetailRow(
                          icon: Icons.format_list_numbered_outlined,
                          label: "Quantity:",
                          value: chemicalQuantity,
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
    );
        }
}
