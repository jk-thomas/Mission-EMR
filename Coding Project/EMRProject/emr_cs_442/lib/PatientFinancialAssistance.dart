import 'package:flutter/material.dart';

class PatientFinancialAssistance extends StatefulWidget {
  final String pageTitle;

  PatientFinancialAssistance({required this.pageTitle});

  @override
  _PatientFinancialAssistanceState createState() => _PatientFinancialAssistanceState();
}

class _PatientFinancialAssistanceState extends State<PatientFinancialAssistance> {
  final _formKey = GlobalKey<FormState>();
  bool _showDonationForm = false;

  void _makeDonation() {
    if (_formKey.currentState!.validate()) {
      // Assuming here you would process the donation...
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Thank You'),
          content: Text('Thank you for donating to our EMR.'),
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
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Since this application is a non-profit organization, the budget is limited. "
                  "There is a yearly cost for maintenance. Our goal is to raise \$25,000 each year "
                  "to keep this application running. We request those who can to kindly consider "
                  "donating to this cause.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            _showDonationForm ? _buildDonationForm() : ElevatedButton(
              onPressed: () {
                setState(() {
                  _showDonationForm = true;
                });
              },
              child: Text('DONATE'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDonationForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          TextFormField(
            decoration: InputDecoration(labelText: 'Card Name'),
            validator: (value) => value!.isEmpty ? 'Please enter card name' : null,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Card Number'),
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? 'Please enter card number' : null,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Expiration'),
            validator: (value) => value!.isEmpty ? 'Please enter expiration date' : null,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'CVV'),
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? 'Please enter CVV' : null,
          ),
          TextFormField(
            decoration: InputDecoration(labelText: 'Billing Zipcode'),
            keyboardType: TextInputType.number,
            validator: (value) => value!.isEmpty ? 'Please enter billing zipcode' : null,
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: _makeDonation,
            child: Text('Make Donation'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
