import 'package:flutter/material.dart';

// Main page listing letters
class PatientLetters extends StatelessWidget {
  final String pageTitle;

  PatientLetters({required this.pageTitle});

  final List<Map<String, String>> letters = [
    {
      "date": "07/12/2023",
      "from": "Primary Care 1941 RM",
      "reason": "Referral",
      "status": "Viewed",
      "message": '''
Hello Muhammad,

Procedures:
REF5 - OP REFERRAL TO ALLERGY
Referred To Provider: 
Referred To Specialty: Allergy and Immunology
Referral ID: 2199527

Your referral has been approved. You can review the details of your referral by taking the following steps:

  Click the "Your Menu" option and search for "referral."
  Pick the "Referrals" option.
  You can select a specific referral to see more details, like the referred to provider's address and the authorization number.

Thank you,
Your NCH Care Team

This letter was initially viewed by Muhammad Muzzammil at 2/21/2024 4:19 PM.
      ''',
    },
    {
      "date": "05/11/2023",
      "from": "Primary Care 1941 RM",
      "reason": "Referral",
      "status": "Viewed",
      "message": '''
Hello Muhammad,

Procedures:
REF19 - OP REFERRAL TO DERMATOLOGY
Referred To Provider: 
Referred To Specialty: Dermatology
Referral ID: 2144459

Your referral has been approved. You can review the details of your referral by taking the following steps:

  Click the "Your Menu" option and search for "referral."
  Pick the "Referrals" option.
  You can select a specific referral to see more details, like the referred to provider's address and the authorization number.

Thank you,
Your NCH Care Team

This letter was initially viewed by Muhammad Muzzammil at 2/21/2024 4:19 PM.
      ''',
    },
    // Add more letter entries as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.green,
            padding: EdgeInsets.all(8.0),
            child: Text("Letters", style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text("Date", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("From", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Reason", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Status", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: letters.length,
              itemBuilder: (context, index) {
                var letter = letters[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LetterDetailPage(letter: letter),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(letter["date"]!),
                        Text(letter["from"]!),
                        Text(letter["reason"]!),
                        Text(letter["status"]!),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Detail page for a specific letter
class LetterDetailPage extends StatelessWidget {
  final Map<String, String> letter;

  LetterDetailPage({required this.letter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Letter Detail"),
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.network("https://www.pngitem.com/pimgs/m/446-4468614_circle-hospital-icon-png-transparent-png.png"),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  letter["message"]!,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
