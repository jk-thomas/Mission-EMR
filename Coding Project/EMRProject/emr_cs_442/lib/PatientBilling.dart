import 'package:flutter/material.dart';

class PatientBilling extends StatelessWidget {
  final String pageTitle;

  PatientBilling({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.network('https://img.freepik.com/free-vector/recycle-paper-with-eco-leaves_78370-872.jpg?size=338&ext=jpg&ga=GA1.1.1700460183.1708300800&semt=ais', width: 40), // Replace with actual logo image URL
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Save time while you save paper! Sign up for paperless billing!",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Community Hospital",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text("Guarantor #1997530 (Muhammad Muzzammil)"),
                  Text("Patients included: You"),
                  SizedBox(height: 48), // Creates vertical space in the middle of the box
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Amount Due",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "\$0.00",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Image.network('https://t4.ftcdn.net/jpg/04/47/99/63/360_F_447996307_bgG98mbZBabtUCcyADZwqE1gplyXtLid.jpg', width: 40), // Replace with actual logo image URL
                SizedBox(width: 8),
                Text("View balance details"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
