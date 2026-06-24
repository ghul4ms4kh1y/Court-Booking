import 'package:court_booking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:court_booking/pages/booking_successfull.dart';

class QrisPayment extends StatelessWidget {
  const QrisPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Qris Payment",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 2,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: EdgeInsets.only(top: 90),
                child: Column(
                  children: [
                    Text(
                      "Payment Amount",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Rp.125.000",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),

            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.transparent),
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(Icons.qr_code_2_outlined, size: 200),
            ),
            SizedBox(height: 20),

            Container(
              decoration: BoxDecoration(
                
              ),
              child: Column(
                children: [
                  Text("Scan For Pay", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    "Free cancellation up to 5 hours before your booking time.",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Free cancellation up to 5 hours before your booking time.Free cancellation up to 5 hours before your booking time.Free cancellation up to 5 hours before your booking time.",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            SizedBox(height: 60,),

            CustomButton(textButton: "I Have Paid", onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookingSuccessful()),
                );
            }),
            SizedBox(height: 15,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share),
                Text("Share"),
                SizedBox(width: 20,),
                Icon(Icons.download),
                Text("Download"),
              ],
            )
          ],
        ),
      ),
    );
  }
}
