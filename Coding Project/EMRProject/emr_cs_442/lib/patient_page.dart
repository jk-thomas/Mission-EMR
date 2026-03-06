import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'patient_page_1.dart'; // Make sure this is the correct path to your patient_page_1.dart file

class PatientPage extends StatefulWidget {
  @override
  _PatientPageState createState() => _PatientPageState();
}

class _PatientPageState extends State<PatientPage> {
  final _formKey = GlobalKey<FormState>();
  String _username = '';
  String _password = '';

  Future<bool> _checkCredentials() async {
    var box = await Hive.openBox(_username);
    var storedPassword = box.get('password'); // Retrieve the stored password
    await box.close(); // It's a good practice to close the box when done.
    return _password == storedPassword; // Compare the entered password with the stored one
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Patient Login"),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            "https://i.pinimg.com/736x/f3/6a/f2/f36af2cd47e98121d5c1318a41a58004.jpg",
            fit: BoxFit.cover,
          ),
          Center(
            child: SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(20.0),
                color: Colors.black.withOpacity(0.5), // Semi-transparent overlay
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        "Patient Login",
                        style: TextStyle(fontSize: 24, color: Colors.white),
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                          labelStyle: TextStyle(color: Colors.white),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue),
                          ),
                        ),
                        style: TextStyle(color: Colors.white),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your username';
                          }
                          return null;
                        },
                        onChanged: (value) => _username = value,
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(),
                          labelStyle: TextStyle(color: Colors.white),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue),
                          ),
                        ),
                        obscureText: true,
                        style: TextStyle(color: Colors.white),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                        onChanged: (value) => _password = value,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            // Check credentials before proceeding
                            if (await _checkCredentials()) {
                              // If credentials match, navigate to the next page
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => BeginPatientPage(_username)),
                              );
                            } else {
                              // If credentials do not match, show an error
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Invalid username or password')),
                              );
                            }
                          }
                        },
                        child: Text('Log In'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
