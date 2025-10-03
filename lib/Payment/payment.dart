import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart'; // Added for input formatters
import 'successPayment.dart'; 

class PaymentScreen extends StatefulWidget {
  final String bookingId;
  final int farmSize;
  final int fertilizerQty;
  final String powerSupply;
  final String waterSource;

  PaymentScreen({
    required this.bookingId,
    required this.farmSize,
    required this.fertilizerQty,
    required this.powerSupply,
    required this.waterSource,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  double totalAmount = 0.0;
  double taxAmount = 0.0;

  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController expiryDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    calculateAmount();
  }

  void calculateAmount() {
    double baseAmount = (widget.farmSize * 50) + (widget.fertilizerQty * 20);

    if (widget.powerSupply == "No" || widget.waterSource == "No") {
      baseAmount += 200;
    }

    taxAmount = baseAmount * 0.12;
    totalAmount = baseAmount + taxAmount;
  }

  Future<void> _selectExpiryDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(DateTime.now().year, DateTime.now().month), // Min expiry is current month
      lastDate: DateTime(DateTime.now().year + 15), // Max expiry 15 years from now
      initialDatePickerMode: DatePickerMode.year, // Start with year selection
    );
    if (pickedDate != null) {
      String formattedDate = "${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year.toString().substring(2)}";
      expiryDateController.text = formattedDate;
    }
  }

  Future<void> savePayment() async {
    if (cardNumberController.text.isEmpty ||
        cvvController.text.isEmpty ||
        expiryDateController.text.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ Please fill all card details")),
      );
      return;
    }
    // Basic validation for card number and CVV length
    if (cardNumberController.text.length != 16) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ Card number must be 16 digits")),
      );
      return;
    }
    if (cvvController.text.length != 3) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ CVV must be 3 digits")),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('payments')
          .doc(widget.bookingId)
          .set({
        'bookingId': widget.bookingId,
        'farmSize': widget.farmSize,
        'fertilizerQty': widget.fertilizerQty,
        'powerSupply': widget.powerSupply,
        'waterSource': widget.waterSource,
        'taxAmount': taxAmount,
        'totalAmount': totalAmount,
        'cardNumber': cardNumberController.text,
        'cvv': cvvController.text,
        'expiryDate': expiryDateController.text,
        'timestamp': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("✅ Payment Successful & Saved")),
      );

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => PaymentSuccessScreen()),
      );

    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Error saving payment: $e")),
      );
    }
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
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Icon(Icons.notifications, color: Colors.white),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 10),
            Text(
              'Order Summary',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Table(
              border: TableBorder.all(color: Colors.grey),
              children: [
                _buildRow('Booking ID', widget.bookingId),
                _buildRow('Farm Size', widget.farmSize.toString()),
                _buildRow('Fertilizer Quantity', widget.fertilizerQty.toString()),
                _buildRow('Power & Water',
                    "${widget.powerSupply} / ${widget.waterSource}"),
                _buildRow('Tax (12% GST)', "₹${taxAmount.toStringAsFixed(2)}"),
                _buildRow(
                  'Total Amount',
                  "₹${totalAmount.toStringAsFixed(2)}",
                  isHighlight: true,
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              "Payment Details",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 20),

            TextField(
              controller: cardNumberController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(16),
              ],
              decoration: InputDecoration(
                labelText: "Card Number",
                hintText: "1234-5678-9012-3456",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: cvvController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
                    ],
                    decoration: InputDecoration(
                      labelText: "CVV",
                      hintText: "012",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: expiryDateController,
                    readOnly: true, // Make TextField read-only
                    onTap: () => _selectExpiryDate(context), // Show picker on tap
                    decoration: InputDecoration(
                      labelText: "Expiry Date",
                      hintText: "MM/YY",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: savePayment,
              child: Text(
                "Pay ₹${totalAmount.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }

  TableRow _buildRow(String label, String value, {bool isHighlight = false}) {
    return TableRow(
      children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: isHighlight ? Colors.green : Colors.black,
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: isHighlight ? Colors.green : Colors.black,
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
