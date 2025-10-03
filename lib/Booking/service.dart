import 'dart:math';
import 'package:dronacharya/Payment/payment.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Service extends StatefulWidget {
  @override
  State<Service> createState() => _ServiceState();
}

class _ServiceState extends State<Service> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController farmSizeController = TextEditingController();
  final TextEditingController farmLocationController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController terrainController = TextEditingController();
  final TextEditingController chemicalQuantityController = TextEditingController();
  final TextEditingController permissionsController = TextEditingController();

  // Dropdown selections
  String? selectedState;
  String? selectedCrop;
  String? selectedChemical;
  String? selectedGrowthStage;
  String? selectedWaterSource;
  String? selectedPowerSupply;

  DateTime? selectedDate;

  bool isLoading = false; // 🔹 Loader state

  /// 🔹 Generate a 6-digit random ID and ensure it’s unique in Firestore
  Future<String> generateUniqueBookingId() async {
    final random = Random();
    String bookingId;

    while (true) {
      bookingId = (100000 + random.nextInt(900000)).toString();
      final doc =
      await FirebaseFirestore.instance.collection('bookings').doc(bookingId).get();
      if (!doc.exists) break; // ✅ Unique ID found
    }

    return bookingId;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.green,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'DronAcharya',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            InkWell(
              child: Icon(Icons.notifications, color: Colors.white),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Main Form UI
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  Text(
                    'Book a Service',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),

                  /// Contact Information
                  Text("Contact Information",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                        labelText: "Name",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    validator: (v) =>
                    v == null || v.isEmpty ? "Enter your name" : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter your email";
                      String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                      if (!RegExp(pattern).hasMatch(v)) return "Enter a valid email";
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: phoneController,
                    decoration: InputDecoration(
                        labelText: "Phone Number",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    maxLength: 10,
                    validator: (v) {
                      if (v == null || v.isEmpty) return "Enter phone number";
                      if (v.length != 10) return "Phone number must be 10 digits";
                      return null;
                    },
                  ),
                  SizedBox(height: 20),

                  /// Farm Details
                  Text("Farm Details",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextFormField(
                    controller: farmSizeController,
                    decoration: InputDecoration(
                        labelText: "Farm Size (in acres)",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (v) =>
                    v == null || v.isEmpty ? "Enter farm size" : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: farmLocationController,
                    decoration: InputDecoration(
                        labelText: "Farm Location",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    validator: (v) =>
                    v == null || v.isEmpty ? "Enter farm location" : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: cityController,
                    decoration: InputDecoration(
                        labelText: "City",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    validator: (v) =>
                    v == null || v.isEmpty ? "Enter city name" : null,
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "State",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    value: selectedState,
                    items: [
                      "Andhra Pradesh",
                      "Arunachal Pradesh",
                      "Assam",
                      "Bihar",
                      "Chhattisgarh",
                      "Delhi",
                      "Goa",
                      "Gujarat",
                      "Haryana",
                      "Himachal Pradesh",
                      "Jammu and Kashmir",
                      "Jharkhand",
                      "Karnataka",
                      "Kerala",
                      "Ladakh",
                      "Madhya Pradesh",
                      "Maharashtra",
                      "Manipur",
                      "Meghalaya",
                      "Mizoram",
                      "Nagaland",
                      "Odisha",
                      "Puducherry",
                      "Punjab",
                      "Rajasthan",
                      "Sikkim",
                      "Tamil Nadu",
                      "Telangana",
                      "Tripura",
                      "Uttar Pradesh",
                      "Uttarakhand",
                      "West Bengal",
                    ]
                        .map((state) =>
                        DropdownMenuItem(value: state, child: Text(state)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedState = val),
                    validator: (v) => v == null ? "Select a state" : null,
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "Select Crop",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    value: selectedCrop,
                    items: [
                      "Rice - चावल",
                      "Wheat - गेहूं",
                      "Maize - मक्का",
                      "Cotton - कपास",
                      "Sugarcane - गन्ना",
                      "Tea - चाय",
                      "Coffee - कॉफी",
                      "Pulses - दालें",
                      "Barley - जौ",
                      "Groundnut - मूंगफली",
                      "Spices - मसाले",
                    ]
                        .map((crop) =>
                        DropdownMenuItem(value: crop, child: Text(crop)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedCrop = val),
                    validator: (v) => v == null ? "Select a crop" : null,
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "Chemical Name",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    value: selectedChemical,
                    items: [
                      "Azoxystrobin",
                      "Chlorpyrifos",
                      "Fenitrothion",
                      "Imidacloprid",
                      "Propiconazole",
                      "Tricyclazole",
                      "Carbendazim",
                      "Buprofezin",
                      "Atrazine",
                      "Tebuconazole",
                      "Hexaconazole",
                      "Mancozeb",
                      "Chlorothalonil",
                      "Copper Oxychloride",
                      "Difenoconazole",
                      "Emamectin Benzoate",
                    ]
                        .map((chem) =>
                        DropdownMenuItem(value: chem, child: Text(chem)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedChemical = val),
                    validator: (v) => v == null ? "Select a chemical" : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: terrainController,
                    decoration: InputDecoration(
                        labelText: "Terrain Information",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: chemicalQuantityController,
                    decoration: InputDecoration(
                        labelText: "Quantity (in liters)",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: (v) =>
                    v == null || v.isEmpty ? "Enter chemical quantity" : null,
                  ),
                  SizedBox(height: 10),
                  // Date Picker
                  ListTile(
                    title: Text(
                      selectedDate == null
                          ? "Select Preferred Date"
                          : "Selected Date: ${DateFormat('dd MMM yyyy').format(selectedDate!)}",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                    trailing: Icon(Icons.calendar_today, color: Colors.green),
                    onTap: () async {
                      DateTime? picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2030),
                        initialDate: DateTime.now(),
                      );
                      if (picked != null) {
                        setState(() {
                          selectedDate = picked;
                        });
                      }
                    },
                  ),
                  if (selectedDate == null)
                    Padding(
                      padding: const EdgeInsets.only(left: 12.0),
                      child: Text("Please select a date",
                          style: TextStyle(color: Colors.red)),
                    ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "Growth Stage",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    value: selectedGrowthStage,
                    items: ["Early Growth", "Mid Growth", "Flowering", "Mature"]
                        .map((stage) =>
                        DropdownMenuItem(value: stage, child: Text(stage)))
                        .toList(),
                    onChanged: (val) =>
                        setState(() => selectedGrowthStage = val),
                    validator: (v) => v == null ? "Select growth stage" : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: permissionsController,
                    decoration: InputDecoration(
                        labelText: "Permissions (if any)",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "Water Source",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    value: selectedWaterSource,
                    items: ["Yes", "No"]
                        .map((opt) =>
                        DropdownMenuItem(value: opt, child: Text(opt)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedWaterSource = val),
                    validator: (v) => v == null ? "Select water source" : null,
                  ),
                  SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                        labelText: "Power Supply",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15.0))),
                    value: selectedPowerSupply,
                    items: ["Yes", "No"]
                        .map((opt) =>
                        DropdownMenuItem(value: opt, child: Text(opt)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedPowerSupply = val),
                    validator: (v) => v == null ? "Select power supply" : null,
                  ),
                  SizedBox(height: 20),

                  /// Buttons
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate() &&
                              selectedDate != null) {
                            setState(() => isLoading = true); // 🔹 Show loader

                            try {
                              String bookingId = await generateUniqueBookingId();

                              await FirebaseFirestore.instance
                                  .collection('bookings')
                                  .doc(bookingId)
                                  .set({
                                'bookingId': bookingId,
                                'name': nameController.text,
                                'email': emailController.text,
                                'phone': phoneController.text,

                                // ✅ Store as int instead of string
                                'farmSize': int.tryParse(farmSizeController.text) ?? 0,
                                'farmLocation': farmLocationController.text,
                                'city': cityController.text,
                                'state': selectedState,
                                'crop': selectedCrop,
                                'chemical': selectedChemical,
                                'terrain': terrainController.text,
                                'chemicalQuantity': int.tryParse(chemicalQuantityController.text) ?? 0,

                                'date': selectedDate!.toIso8601String(),
                                'growthStage': selectedGrowthStage,
                                'permissions': permissionsController.text,
                                'waterSource': selectedWaterSource,
                                'powerSupply': selectedPowerSupply,
                                'createdAt': FieldValue.serverTimestamp(),
                                'userId': 'YOUR_USER_ID', // TODO: Replace with actual user ID
                              });


                              // 🔹 Hide loader before navigating
                              setState(() => isLoading = false);

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PaymentScreen(
                                    bookingId: bookingId,
                                    farmSize:
                                    int.tryParse(farmSizeController.text) ??
                                        0,
                                    fertilizerQty: int.tryParse(
                                        chemicalQuantityController.text) ??
                                        0,
                                    powerSupply: selectedPowerSupply ?? "No",
                                    waterSource: selectedWaterSource ?? "No",
                                  ),
                                ),
                              );
                            } catch (e) {
                              setState(() => isLoading = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Error: $e")),
                              );
                            }
                          }
                        },
                        child: Text(
                          "Process Payment",
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                      SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          _formKey.currentState!.reset();
                          nameController.clear();
                          emailController.clear();
                          phoneController.clear();
                          farmSizeController.clear();
                          farmLocationController.clear();
                          cityController.clear();
                          terrainController.clear();
                          chemicalQuantityController.clear();
                          permissionsController.clear();
                          setState(() {
                            selectedDate = null;
                            selectedState = null;
                            selectedCrop = null;
                            selectedChemical = null;
                            selectedGrowthStage = null;
                            selectedWaterSource = null;
                            selectedPowerSupply = null;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white),
                        child: Text(
                          "Cancel Booking",
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),

          // 🔹 Loader Overlay
          if (isLoading)
            Container(
              color: Colors.black54,
              child: Center(
                child: CircularProgressIndicator(color: Colors.green),
              ),
            ),
        ],
      ),
    );
  }
}
