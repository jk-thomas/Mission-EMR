import 'package:flutter/material.dart';
import 'PatientScheduleAppointmentPage.dart'; // Import the appointment page

class PatientCareTeam extends StatelessWidget {
  final String pageTitle;
  final String username;

  PatientCareTeam({required this.pageTitle, required this.username});

  @override
  Widget build(BuildContext context) {
    TextEditingController messageController = TextEditingController(); // Controller for the input field

    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage('https://www.nch.org/wp-content/uploads/jowella-pineda-480x480.jpg'), // Replace with actual image URL
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. Jowella R Pineda",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // Show message dialog
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text("Send Message"),
                                  content: TextField(
                                    controller: messageController,
                                    decoration: InputDecoration(hintText: "Type your message here"),
                                  ),
                                  actions: <Widget>[
                                    TextButton(
                                      child: Text('Cancel'),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                    ),
                                    TextButton(
                                      child: Text('Send'),
                                      onPressed: () {
                                        // Logic to handle message sending
                                        Navigator.of(context).pop(); // Close the dialog
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              content: Text("Your message was sent successfully"),
                                              actions: <Widget>[
                                                TextButton(
                                                  child: Text('OK'),
                                                  onPressed: () {
                                                    Navigator.of(context).pop(); // Close the success dialog
                                                  },
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Text('Send Message'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // Navigate to schedule appointment page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PatientScheduleAppointmentPage(pageTitle: 'Schedule an Appointment', username: username),
                              ),
                            );
                          },
                          child: Text('Schedule Appointment'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text("Experience: 11 Years in Practice"),
                  Text("Languages Spoken: Filipino, Tagalog (Filipino)"),
                  Text("Board Specialty: Internal Medicine"),
                  SizedBox(height: 10),
                  Text(
                    "Education",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text("Medical School: University of The Philippines (Manila)"),
                  Text("Residency: University of Connecticut Health Science Center (Farmington)"),
                  Text("Fellowship: Northwestern University Medical Center (Illinois)"),
                  SizedBox(height: 10),
                  Text(
                    "NCH Facilities",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text("Northwest Community Hospital"),
                  SizedBox(height: 10),
                  Text(
                    "Accepted Insurance",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "To find out if this healthcare professional accepts your insurance plan, it is important to verify coverage with your health insurance company.",
                  ),
                  // You can continue listing insurance options or any other information here
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
