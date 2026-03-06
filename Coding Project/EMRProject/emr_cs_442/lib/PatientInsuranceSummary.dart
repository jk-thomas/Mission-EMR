import 'package:flutter/material.dart';

class PatientInsuranceSummary extends StatelessWidget {
  final String pageTitle;

  PatientInsuranceSummary({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Insurance Summary",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                "Please note: If you make a change to your insurance coverage, this could affect current and previous claims with your insurance company.",
                style: TextStyle(fontSize: 16),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(16.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Insurance on file", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal)),
                  SizedBox(height: 10),
                  Text("Blue Cross Community Plan ", style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                  SizedBox(height: 10),
                  Text("Subscriber Name", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  Text("Muhammad, Muzzammil", style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                  SizedBox(height: 10),
                  Text("Subscriber Number", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  Text("XOG44957374", style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                  SizedBox(height: 10),
                  Text("Group Number", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  Text("HMT0048443", style: TextStyle(fontSize: 16, color: Colors.deepPurple)),
                  SizedBox(height: 20),
                  Text(
                    "Add insurance card photos",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  Text(
                    "Uploading images of your card now will help speed up the check-in process for your next visit.",
                    style: TextStyle(fontSize: 16, color: Colors.deepPurple),
                  ),
                  SizedBox(height: 10),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Functionality to upload images
                      },
                      icon: Icon(Icons.camera_alt, color: Colors.white),
                      label: Text("Upload Card"),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
