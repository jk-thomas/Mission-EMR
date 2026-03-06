// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
//
// class ShowAppointments extends StatefulWidget {
//   final String pageTitle;
//
//   ShowAppointments({Key? key, required this.pageTitle}) : super(key: key);
//
//   @override
//   _ShowAppointmentsState createState() => _ShowAppointmentsState();
// }
//
// class _ShowAppointmentsState extends State<ShowAppointments> {
//   late Future<List<String>> _fullNames;
//
//   Future<List<String>> _getAllFullNames() async {
//     List<String> fullNames = [];
//
//     try {
//       // Open the master box
//       var masterBox = await Hive.openBox('masterBox');
//
//       // Retrieve the list of usernames from the 'accounts' key
//       var usernames = masterBox.get('accounts', defaultValue: <String>[]);
//
//       // Close the master box
//       await masterBox.close();
//
//       // Iterate through each username
//       for (var username in usernames) {
//         // Open the box corresponding to the username
//         var box = await Hive.openBox(username);
//
//         // Retrieve the full name from the box
//         var fullName = box.get('fullName');
//
//         // If full name is not null, add it to the list
//         if (fullName != null) {
//           fullNames.add(fullName.toString()); // Convert to string if needed
//         }
//
//         // Close the box
//         await box.close();
//       }
//
//       return fullNames;
//     } catch (e) {
//       // Throw the error to propagate it up the call stack
//       throw Exception('Error retrieving full names: $e');
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _fullNames = _getAllFullNames();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.pageTitle),
//       ),
//       body: FutureBuilder<List<String>>(
//         future: _fullNames,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.done) {
//             if (snapshot.hasError) {
//               print("Error: ${snapshot.error}");
//               return Center(child: Text("Error loading full names"));
//             }
//
//             return ListView.builder(
//               itemCount: snapshot.data?.length ?? 0,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   title: Text(snapshot.data![index], style: TextStyle(color: Colors.black)),
//                 );
//               },
//             );
//           } else {
//             // Show a loading spinner while waiting for the data
//             return Center(child: CircularProgressIndicator());
//           }
//         },
//       ),
//     );
//   }
// }

//-----------------------------------------------

// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
//
// class ShowAppointments extends StatefulWidget {
//   final String pageTitle;
//
//   ShowAppointments({Key? key, required this.pageTitle}) : super(key: key);
//
//   @override
//   _ShowAppointmentsState createState() => _ShowAppointmentsState();
//
//   // Function to print account names and full names
//   static void printAccountFullNames() async {
//     try {
//       // Open the accountsBox
//       var accountsBox = await Hive.openBox('accountsBox');
//
//       // Get account names from the box
//       var accountNames = accountsBox.get('accountNames', defaultValue: <String>[]);
//
//       // Print account names and their corresponding full names
//       print('Account Names and Full Names:');
//       for (var accountName in accountNames) {
//         // Open the box corresponding to the account name
//         var box = await Hive.openBox(accountName);
//
//         // Get the full name from the box
//         var fullName = box.get('fullName');
//
//         // Print account name and full name
//         print('$accountName: $fullName');
//
//         // Close the box
//         await box.close();
//       }
//
//       // Close the accountsBox
//       await accountsBox.close();
//     } catch (e) {
//       print('Error retrieving account names and full names: $e');
//     }
//   }
// }
//
// class _ShowAppointmentsState extends State<ShowAppointments> {
//   @override
//   void initState() {
//     super.initState();
//     ShowAppointments.printAccountFullNames(); // Call the function from the class
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.pageTitle),
//       ),
//       body: Center(
//         child: Text('Show Appointments Page'), // Placeholder content
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(MaterialApp(
//     home: ShowAppointments(pageTitle: 'Upcoming Appointments'),
//   ));
// }


import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ShowAppointments extends StatefulWidget {
  final String pageTitle;

  ShowAppointments({Key? key, required this.pageTitle}) : super(key: key);

  @override
  _ShowAppointmentsState createState() => _ShowAppointmentsState();

  // Function to retrieve and display account names and full names
  static Future<List<String>> getAccountFullNames() async {
    List<String> accountFullNames = [];

    try {
      // Open the accountsBox
      var accountsBox = await Hive.openBox('accountsBox');

      // Get account names from the box
      var accountNames = accountsBox.get('accountNames', defaultValue: <String>[]);

      // Iterate through each account name
      for (var accountName in accountNames) {
        // Open the box corresponding to the account name
        var box = await Hive.openBox(accountName);

        // Get the full name from the box
        var fullName = box.get('fullName');
        var time = box.get('appointment');

        // Combine account name and full name
        if(time != null){
          var accountFullName = '$fullName: $time';
          accountFullNames.add(accountFullName);
        }


        // Close the box
        await box.close();
      }

      // Close the accountsBox
      await accountsBox.close();
    } catch (e) {
      print('Error retrieving account names and full names: $e');
    }

    return accountFullNames;
  }
}

class _ShowAppointmentsState extends State<ShowAppointments> {
  late Future<List<String>> _accountFullNames;

  @override
  void initState() {
    super.initState();
    _accountFullNames = ShowAppointments.getAccountFullNames(); // Call the function from the class
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
      ),
      body: Center(
        child: FutureBuilder<List<String>>(
          future: _accountFullNames,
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
                    child: Text(snapshot.data![index], style: TextStyle(fontSize: 18)),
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
    home: ShowAppointments(pageTitle: 'Upcoming Appointments'),
  ));
}
