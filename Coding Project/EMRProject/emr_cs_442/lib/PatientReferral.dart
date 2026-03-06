import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class PatientReferral extends StatefulWidget {
  final String pageTitle;
  final String username;

  PatientReferral({required this.pageTitle, required this.username});

  @override
  _PatientReferralState createState() => _PatientReferralState();
}

class _PatientReferralState extends State<PatientReferral> {
  final _formKey = GlobalKey<FormState>();
  String providerRequested = '';
  String reason = '';
  String message = '';

  void _clearForm() {
    setState(() {
      providerRequested = '';
      reason = '';
      message = '';
    });
  }

  void _sendReferral() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Combine providerRequested, reason, and message with two newlines
      String referralContent = 'Provider Requested: $providerRequested\nReason: $reason\nMessage: $message';

      // Open Hive box
      Hive.openBox(widget.username).then((box) {
        // Add referral content to Hive box under the key 'referral'
        box.put('referral', referralContent);
      });

      // Show success dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text("Referral was successfully requested"),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
            ),
          ],
        ),
      );

      // Clear form fields
      _clearForm();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                "Request a Referral",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  "All pieces of information are required to request a referral.\n\nThe typical response time is one business day.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              Text(
                "From: Muhammad Muzzammil",
                style: TextStyle(fontSize: 16, color: Colors.green),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: "Provider Requested:",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.person, color: Colors.red),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a provider';
                    }
                    return null;
                  },
                  onSaved: (value) => providerRequested = value!,
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Reason:",
                  prefixIcon: Icon(Icons.help, color: Colors.red),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a reason';
                  }
                  return null;
                },
                onSaved: (value) => reason = value!,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: "Message:",
                    prefixIcon: Icon(Icons.message, color: Colors.red),
                  ),
                  maxLines: 5,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a message';
                    }
                    return null;
                  },
                  onSaved: (value) => message = value!,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _sendReferral,
                    child: Text("Send", style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                  ElevatedButton(
                    onPressed: _clearForm,
                    child: Text("Cancel", style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
