// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
//
// class RegisterPatientPage extends StatefulWidget {
//   final String pageTitle;
//
//   RegisterPatientPage({Key? key, required this.pageTitle}) : super(key: key);
//
//   @override
//   _RegisterPatientPageState createState() => _RegisterPatientPageState();
// }
//
// class _RegisterPatientPageState extends State<RegisterPatientPage> {
//   final _formKey = GlobalKey<FormState>();
//   String _username = '';
//   String _password = '';
//   String _fullName = ''; // Added variable for full name
//   bool _isRegistered = false;
//
//   Future<void> _registerAccount() async {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();
//
//       // Open a Hive box with the username as its name
//       var box = await Hive.openBox(_username);
//
//       // Store the password and full name in the box.
//       await box.put('password', _password);
//       await box.put('fullName', _fullName); // Store the full name
//
//       // Close the box when done
//       await box.close();
//
//       // Update the UI
//       setState(() {
//         _isRegistered = true;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.pageTitle),
//       ),
//       body: Center(
//         child: Padding(
//           padding: EdgeInsets.all(24.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 TextFormField(
//                   decoration: InputDecoration(labelText: 'Username'),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a username';
//                     }
//                     return null;
//                   },
//                   onSaved: (value) => _username = value!,
//                 ),
//                 TextFormField(
//                   decoration: InputDecoration(labelText: 'Password'),
//                   obscureText: true,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter a password';
//                     }
//                     return null;
//                   },
//                   onSaved: (value) => _password = value!,
//                 ),
//                 TextFormField( // Added TextFormField for full name
//                   decoration: InputDecoration(labelText: 'Full Name'),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter your full name';
//                     }
//                     return null;
//                   },
//                   onSaved: (value) => _fullName = value!,
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: () {
//                     _registerAccount();
//                   },
//                   child: Text('Create Patient Account'),
//                 ),
//                 if (_isRegistered)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       'Patient account was registered and can now be used.',
//                       style: TextStyle(color: Colors.green),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class RegisterPatientPage extends StatefulWidget {
  final String pageTitle;

  RegisterPatientPage({Key? key, required this.pageTitle}) : super(key: key);

  @override
  _RegisterPatientPageState createState() => _RegisterPatientPageState();
}

class _RegisterPatientPageState extends State<RegisterPatientPage> {
  final _formKey = GlobalKey<FormState>();
  String _username = '';
  String _password = '';
  String _fullName = ''; // Added variable for full name
  bool _isRegistered = false;

  // Future<void> _registerAccount() async {
  //   if (_formKey.currentState!.validate()) {
  //     _formKey.currentState!.save();
  //
  //     // Open a Hive box with the username as its name
  //     var box = await Hive.openBox(_username);
  //
  //     // Store the password and full name in the box.
  //     await box.put('password', _password);
  //     await box.put('fullName', _fullName); // Store the full name
  //
  //     // Close the box when done
  //     await box.close();
  //
  //     // Open or create the master box
  //     var masterBox = await Hive.openBox('masterBox');
  //
  //     // Store the username in the master box
  //     await masterBox.put('accounts', _username);
  //
  //     // Close the master box
  //     await masterBox.close();
  //
  //     // Update the UI
  //     setState(() {
  //       _isRegistered = true;
  //     });
  //   }
  // }

  Future<void> _registerAccount() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Open a Hive box with the username as its name
      var box = await Hive.openBox(_username);

      // Store the password and full name in the box.
      await box.put('password', _password);
      await box.put('fullName', _fullName); // Store the full name

      // Close the box when done
      await box.close();

      // Open or create the fixed box for storing account names
      var accountsBox = await Hive.openBox('accountsBox');

      // Retrieve the list of account names from the fixed box
      var accountNames = accountsBox.get('accountNames', defaultValue: <String>[]);

      // Add the new username to the list of account names
      accountNames.add(_username);

      // Store the updated list of account names back into the fixed box
      await accountsBox.put('accountNames', accountNames);

      // Close the fixed box
      await accountsBox.close();

      // Update the UI
      setState(() {
        _isRegistered = true;
      });
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                TextFormField(
                  decoration: InputDecoration(labelText: 'Username'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a username';
                    }
                    return null;
                  },
                  onSaved: (value) => _username = value!,
                ),
                TextFormField(
                  decoration: InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password';
                    }
                    return null;
                  },
                  onSaved: (value) => _password = value!,
                ),
                TextFormField( // Added TextFormField for full name
                  decoration: InputDecoration(labelText: 'Full Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                  onSaved: (value) => _fullName = value!,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _registerAccount();
                  },
                  child: Text('Create Patient Account'),
                ),
                if (_isRegistered)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Patient account was registered and can now be used.',
                      style: TextStyle(color: Colors.green),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
