import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class StaffReferrals extends StatefulWidget {
  final String pageTitle;

  StaffReferrals({Key? key, required this.pageTitle}) : super(key: key);

  @override
  _StaffReferralsState createState() => _StaffReferralsState();

  // Function to retrieve and display account names and full names
  static Future<List<Map<String, String>>> getAccountReferrals() async {
    List<Map<String, String>> accountReferrals = [];

    try {
      // Open the accountsBox
      var accountsBox = await Hive.openBox('accountsBox');

      // Get account names from the box
      var accountNames = accountsBox.get('accountNames', defaultValue: <String>[]);

      // Iterate through each account name
      for (var accountName in accountNames) {
        // Open the box corresponding to the account name
        var box = await Hive.openBox(accountName);

        // Get the full name and referral from the box
        var fullName = box.get('fullName');
        var referral = box.get('referral');

        // Check if both fullName and referral are not null
        if (fullName != null && referral != null) {
          // Combine full name and referral
          var accountReferral = {'fullName': fullName.toString(), 'referral': referral.toString()};
          accountReferrals.add(accountReferral);
        }

        // Close the box
        await box.close();
      }

      // Close the accountsBox
      await accountsBox.close();
    } catch (e) {
      print('Error retrieving account referrals: $e');
    }

    return accountReferrals;
  }

}

class _StaffReferralsState extends State<StaffReferrals> {
  late Future<List<Map<String, String>>> _accountReferrals;

  @override
  void initState() {
    super.initState();
    _accountReferrals = StaffReferrals.getAccountReferrals(); // Call the function from the class
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
      ),
      body: Center(
        child: FutureBuilder<List<Map<String, String>>>(
          future: _accountReferrals,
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
                        Text('Full Name: ${snapshot.data![index]['fullName']}', style: TextStyle(fontSize: 18)),
                        SizedBox(height: 8),
                        Text('Referral: ${snapshot.data![index]['referral']}', style: TextStyle(fontSize: 16)),
                        Divider(), // Add a divider between each referral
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
    home: StaffReferrals(pageTitle: 'Staff Referrals'),
  ));
}
