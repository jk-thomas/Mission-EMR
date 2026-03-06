import 'package:flutter/material.dart';

class PatientShareEverywhere extends StatelessWidget {
  final String pageTitle;

  PatientShareEverywhere({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Grant one-time, limited access to the health information you can see in NCH MyChart, including:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple),
            ),
            SizedBox(height: 10),
            Text(
              '• Medications\n• Allergies\n• Health Issues\n• Immunizations',
              style: TextStyle(fontSize: 16, color: Colors.blueAccent),
            ),
            SizedBox(height: 20),
            Text(
              'The person accessing your record will also be able to write a clinical note to your care team.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple),
            ),
            SizedBox(height: 20),
            Text(
              'If you request a share code, it will expire after 60 minutes.',
              style: TextStyle(fontSize: 16, color: Colors.redAccent),
            ),
            SizedBox(height: 20),
            Text(
              "Who's accessing your record?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: 'Name',
                labelStyle: TextStyle(color: Colors.teal),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.teal),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // You might want to replace this with actual functionality
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Done'),
                    content: Text('Request for share code has been processed.'),
                    actions: <Widget>[
                      TextButton(
                        child: Text('OK'),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ],
                  ),
                );
              },
              child: Text('Request Share Code'),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white, backgroundColor: Colors.pink, // Text color
              ),
            ),
          ],
        ),
      ),
    );
  }
}
