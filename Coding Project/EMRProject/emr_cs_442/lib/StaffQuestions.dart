import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class StaffQuestions extends StatefulWidget {
  final String pageTitle;

  StaffQuestions({Key? key, required this.pageTitle}) : super(key: key);

  @override
  _StaffQuestionsState createState() => _StaffQuestionsState();

  // Function to retrieve and display account names and emails
  static Future<List<Map<String, String>>> getAccountEmails() async {
    List<Map<String, String>> accountEmails = [];

    try {
      // Open the accountsBox
      var accountsBox = await Hive.openBox('accountsBox');

      // Get account names from the box
      var accountNames = accountsBox.get('accountNames', defaultValue: <String>[]);

      // Iterate through each account name
      for (var accountName in accountNames) {
        // Open the box corresponding to the account name
        var box = await Hive.openBox(accountName);

        // Get the full name and email from the box
        var fullName = box.get('fullName');
        var email = box.get('email');

        // Check if email is not null
        if (email != null) {
          // Combine full name and email
          var accountEmail = {'fullName': fullName.toString(), 'email': email.toString()};
          accountEmails.add(accountEmail);
        }

        // Close the box
        await box.close();
      }

      // Close the accountsBox
      await accountsBox.close();
    } catch (e) {
      print('Error retrieving account emails: $e');
    }

    return accountEmails;
  }
}

class _StaffQuestionsState extends State<StaffQuestions> {
  late Future<List<Map<String, String>>> _accountEmails;

  @override
  void initState() {
    super.initState();
    _accountEmails = StaffQuestions.getAccountEmails(); // Call the function from the class
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
      ),
      body: Center(
        child: FutureBuilder<List<Map<String, String>>>(
          future: _accountEmails,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              }

              return ListView.builder(
                itemCount: snapshot.data?.length ?? 0,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Name: ${snapshot.data![index]['fullName']}', style: TextStyle(fontSize: 18)),
                        if (snapshot.data![index]['email'] != null)
                          Text('Email: ${snapshot.data![index]['email']}', style: TextStyle(fontSize: 16)),
                        SizedBox(height: 8),
                        Divider(), // Add a divider between each question
                      ],
                    ),
                  );
                },
              );
            } else {
              return CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: StaffQuestions(pageTitle: 'Staff Questions'),
  ));
}
