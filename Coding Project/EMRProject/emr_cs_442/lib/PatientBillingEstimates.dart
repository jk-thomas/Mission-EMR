import 'package:flutter/material.dart';

class PatientBillingEstimates extends StatelessWidget {
  final String pageTitle;

  PatientBillingEstimates({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                "Estimates",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            ),
            Text(
              "Are you wondering what a procedure will cost? Get an estimate for common procedures from one of our locations near you.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Functionality to create a new estimate
              },
              child: Text("Create a new estimate"),
            ),
            SizedBox(height: 20),
            Text(
              "You don't have any estimates right now.",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
