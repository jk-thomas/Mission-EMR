import 'package:flutter/material.dart';

class PatientSharingHubPage extends StatelessWidget {
  final String pageTitle;

  PatientSharingHubPage({required this.pageTitle});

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
            Text(
              'Sharing Hub',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            SizedBox(height: 16),
            Text(
              'There are many ways to share your health information. Let us help you find what you need.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 32),
            Text(
              'Who do you want to share your health information with?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SharingOptionsPage(option: 'Family')),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.green,
                elevation: 5,
                padding: EdgeInsets.all(16),
              ),
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Family', style: TextStyle(fontSize: 18)),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SharingOptionsPage(option: 'Healthcare Providers')),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.orange,
                elevation: 5,
                padding: EdgeInsets.all(16),
              ),
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Healthcare Providers', style: TextStyle(fontSize: 18)),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SharingOptionsPage(option: 'Self')),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.blue,
                elevation: 5,
                padding: EdgeInsets.all(16),
              ),
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Self', style: TextStyle(fontSize: 18)),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SharingOptionsPage extends StatelessWidget {
  final String option;

  SharingOptionsPage({required this.option});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(option),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Downloaded'),
                    duration: Duration(seconds: 1), // Adjust duration as needed
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.blue,
                elevation: 5,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
              child: Text('Download', style: TextStyle(fontSize: 18)),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Requested'),
                    duration: Duration(seconds: 1), // Adjust duration as needed
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.green,
                elevation: 5,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
              child: Text('Request Formal Copy', style: TextStyle(fontSize: 18)),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Approved'),
                    duration: Duration(seconds: 1), // Adjust duration as needed
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.orange,
                elevation: 5,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
              child: Text('Give Third-Party Access', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

