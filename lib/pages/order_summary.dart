import 'package:court_booking/pages/payment_method.dart';
import 'package:flutter/material.dart';
import 'package:court_booking/widgets/button.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 2,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        child: Column(
          children: [
            Card(
              color: Colors.grey.shade100,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Basketball Court A",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Indoor || Air Conditioned",
                          style: GoogleFonts.poppins(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Icon(Icons.calendar_today),
                            Text("Date"),
                            Spacer(),
                            Text("Today, Dec 15"),
                          ],
                        ),
                        SizedBox(height: 10),
                        Divider(height: 30, thickness: 1),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.hourglass_empty),
                            Text("Duration"),
                            Spacer(),
                            Text("2 Hours"),
                          ],
                        ),
                        SizedBox(height: 10),
                        Divider(height: 30, thickness: 1),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.local_offer),
                            Text("Price per Hour"),
                            Spacer(),
                            Text("Rp.50.000"),
                          ],
                        ),
                        SizedBox(height: 30),
                        Row(
                          children: [
                            Text("Subtotal (2 hours)"),
                            Spacer(),
                            Text("Rp.50.000"),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Text("Service Fee"),
                            Spacer(),
                            Text("Rp.5.000"),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Text("Total"),
                            Spacer(),
                            Text("Rp.105.000"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Color(0xFFF8F8F8),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Booking Policy",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "Free cancellation up to 5 hours before your booking time. Equipment rental available on-site.",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            CustomButton(
              textButton: "Choose Payment Method",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentMethod()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
