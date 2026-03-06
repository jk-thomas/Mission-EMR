import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class PatientAskQuestion extends StatefulWidget {
  final String pageTitle;
  final String username;

  PatientAskQuestion({required this.pageTitle, required this.username});

  @override
  _PatientAskQuestionState createState() => _PatientAskQuestionState();
}

class _PatientAskQuestionState extends State<PatientAskQuestion> {
  final _formKey = GlobalKey<FormState>();
  String _subject = '';
  String _emailBody = '';
  bool _emailSent = false;

  void _sendEmail() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Combine subject and email body with two newlines
      String emailContent = 'Subject: $_subject\n\n$_emailBody\n';

      // Open Hive box
      Hive.openBox(widget.username).then((box) {
        // Add email content to Hive box under the key 'email'
        box.put('email', emailContent);
      });

      // Update state to indicate email sent
      setState(() {
        _emailSent = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: _emailSent
            ? Center(child: Text("Email sent", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))
            : Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text("To: myhospital@emr.com", style: TextStyle(fontSize: 16)),
              Text("From: MyAccount", style: TextStyle(fontSize: 16)),
              TextFormField(
                decoration: InputDecoration(labelText: 'Subject'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a subject';
                  }
                  return null;
                },
                onSaved: (value) => _subject = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Compose email'),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please compose your email';
                  }
                  return null;
                },
                onSaved: (value) => _emailBody = value!,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: _sendEmail,
                  child: Text('Send Email'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
