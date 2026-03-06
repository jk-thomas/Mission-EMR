import 'package:flutter/material.dart';

class PatientCovid extends StatelessWidget {
  final String pageTitle;

  PatientCovid({required this.pageTitle});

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
                CircleAvatar(
                  backgroundImage: NetworkImage('https://d1csarkz8obe9u.cloudfront.net/posterpreviews/man-vector-design-template-1ba90da9b45ecf00ceb3b8ae442ad32c_screen.jpg?ts=1601484738'), // Example patient image URL
                  radius: 40,
                ),
                SizedBox(width: 10),
                Text("Muhammad Muzzammil", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {}, // Placeholder for functionality
                  icon: Image.network('https://seeklogo.com/images/Q/qr-code-logo-27ADB92152-seeklogo.com.png', width: 20), // QR code logo
                  label: Text("QR Codes", style: TextStyle(color: Colors.black)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                ElevatedButton.icon(
                  onPressed: () {}, // Placeholder for functionality
                  icon: Image.network('https://www.stouffvilletoyota.com/wp-content/uploads/2019/08/download-logo-png-image-77292.png', width: 20), // Download logo
                  label: Text("Download", style: TextStyle(color: Colors.black)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text("No vaccine doses found"),
            SizedBox(height: 20),
            Container(
              color: Colors.lightBlue,
              padding: EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text("Not seeing your vaccine dose?", style: TextStyle(fontSize: 16, color: Colors.black87)),
                  Text("If you received a COVID-19 vaccine and don't see it here, check for updates from vaccination registries."),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {}, // Placeholder for functionality
                        child: Text("Update", style: TextStyle(color: Colors.black)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      ),
                      OutlinedButton(
                        onPressed: () {}, // Placeholder for functionality
                        child: Text("Not Now"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Card(
              child: ExpansionTile(
                leading: Image.network('https://img.freepik.com/premium-vector/coronavirus-bacteria-icon-simple-logo-corona-virus-vector-illustration_87543-6579.jpg', width: 20), // COVID-19 icon
                title: Text("No Covid-19 Test results found in the past 30 days"),
                children: <Widget>[
                  ListTile(
                    title: Text("Virus not detected"),
                    trailing: Text("June 28, 2023"),
                  ),
                  ListTile(
                    title: Text("Virus not detected"),
                    trailing: Text("January 05, 2023"),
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
