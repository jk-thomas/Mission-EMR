import 'package:flutter/material.dart';

class PatientPersonalInfo extends StatelessWidget {
  final String pageTitle;

  PatientPersonalInfo({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    const String fixedImageUrl = 'https://thumbs.dreamstime.com/z/contact-us-call-mail-icons-contact-us-call-mail-icons-white-background-vector-illustration-117513360.jpg?ct=jpeg';

    final Map<String, dynamic> patient = {
      "name": "Muhammad Muzzammil",
      "gender": "Male",
      "age": "30",
      "address": "123 Main St, City, State",
      "phone": "(123) 456-7890",
      "email": "mmuzz.muzz@example.com",
      "language": "English",
      "race": "White",
      "maritalStatus": "Single",
      "bloodType": "O+",
      "allergies": ["Peanuts", "Penicillin"],
    };

    return Scaffold(

      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.network(
                  fixedImageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  bottom: 20,
                  child: Text(
                    "Contact Information",
                    style: TextStyle(fontSize: 20, color: Colors.deepOrangeAccent, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          leading: Icon(Icons.phone),
                          title: Text(
                            patient["phone"]!,
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          leading: Icon(Icons.email),
                          title: Text(
                            patient["email"]!,
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                // Implement logic for editing contact information
                              },
                              child: Text(
                                "Edit",
                                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Stack(
              alignment: Alignment.center,
              children: [
                Image.network(
                  "https://cdn-icons-png.freepik.com/512/3076/3076404.png",
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  bottom: 20,
                  child: Text(
                    "Details About Me",
                    style: TextStyle(fontSize: 20, color: Colors.deepOrange, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ListTile(
                          title: Text(
                            patient["name"]!,
                            style: TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Gender: ${patient["gender"]}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Age: ${patient["age"]}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Language: ${patient["language"]}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Race: ${patient["race"]}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Marital Status: ${patient["maritalStatus"]}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Blood Type: ${patient["bloodType"]}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        ListTile(
                          title: Text(
                            "Allergies: ${patient["allergies"].join(", ")}",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                // Implement logic for editing personal information
                              },
                              child: Text(
                                "Edit",
                                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
