import 'package:flutter/material.dart';
import 'patient_page.dart'; // Assuming this file exists for the patient page
import 'staff_page.dart'; // Assuming this file exists for the staff member page
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized(); // Ensures plugin services are initialized
  final appDocumentDir = await getApplicationDocumentsDirectory(); // Gets the directory path
  Hive.init(appDocumentDir.path);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Use Stack to overlay UI components over the background image
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // Background image from URL
          Image.network(
            "https://i.pinimg.com/736x/20/e9/16/20e9161545733d0568855b940961994a.jpg",
            fit: BoxFit.cover,
          ),
          Center(
            child: SingleChildScrollView( // Use SingleChildScrollView to ensure the content is scrollable if it overflows
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Logo image on top
                  Image.asset("./images/emrlogo.png", width: 300, height: 250),
                  SizedBox(height: 20), // Space between logo and text
                  Text(
                    "Please choose below to continue logging in as",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          blurRadius: 5.0,
                          color: Colors.black,
                          offset: Offset(2.0, 2.0),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20), // Space between text and first button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black, backgroundColor: Colors.white.withOpacity(0.8), shape: StadiumBorder(),
                      padding: EdgeInsets.symmetric(horizontal: 48, vertical: 20), // Text color
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PatientPage()),
                      );
                    },
                    child: Text("I am Patient"),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black, backgroundColor: Colors.white.withOpacity(0.8), shape: StadiumBorder(),
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20), // Text color
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => StaffPage()),
                      );
                    },
                    child: Text("I am Staff Member"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
