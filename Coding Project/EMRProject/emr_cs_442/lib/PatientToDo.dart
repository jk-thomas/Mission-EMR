import 'package:flutter/material.dart';

class PatientToDo extends StatefulWidget {
  final String pageTitle;

  PatientToDo({required this.pageTitle});

  @override
  _PatientToDoState createState() => _PatientToDoState();
}

class _PatientToDoState extends State<PatientToDo> {
  bool emailReminders = true;
  bool timeZoneAlert = true;
  String selectedTime = "6:00 AM";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          ExpansionTile(
            leading: Image.network('https://cdn-icons-png.flaticon.com/512/906/906334.png', width: 40), // Replace with actual tasks logo URL
            title: Text("Tasks"),
            children: <Widget>[
              ListTile(
                title: Text("No tasks to view at this time.\nCreate your own tasks or start a care plan by clicking the More button above."),
                leading: Image.network('https://mychart.nch.org/MyChart/en-US/images/todo_zero_state.png', width: 50), // Replace with actual image URL
              ),
            ],
          ),
          ExpansionTile(
            leading: Image.network('https://logopond.com/logos/4746d483d9342d997c0b8bb156c69e2f.png', width: 40), // Replace with actual progress logo URL
            title: Text("Progress"),
            children: <Widget>[
              ListTile(
                title: Text("No progress to show."),
              ),
            ],
          ),
          ExpansionTile(
            leading: Image.network('https://bridgeofdon.aberdeen.sch.uk/wp/wp-content/uploads/2014/04/staffchanges-.png', width: 40), // Replace with actual changes logo URL
            title: Text("Changes"),
            children: <Widget>[
              ListTile(
                title: Text("There are no recent changes to your tasks."),
              ),
            ],
          ),
          ExpansionTile(
            leading: Image.network('https://i.pinimg.com/originals/12/36/de/1236de5bbc669be9f9ccfbb58891e936.png', width: 40), // Replace with actual reminders logo URL
            title: Text("Manage Reminders"),
            children: <Widget>[
              SwitchListTile(
                title: Text("Emails"),
                subtitle: Text("Receive a summary of reminders in a daily email notification"),
                value: emailReminders,
                onChanged: (bool value) {
                  setState(() {
                    emailReminders = value;
                  });
                },
              ),
              ListTile(
                title: Text(
                  "Daily summary",
                  style: TextStyle(color: Colors.green),
                ),
                trailing: DropdownButton<String>(
                  value: selectedTime,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedTime = newValue!;
                    });
                  },
                  items: <String>['6:00 AM', '7:00 AM', '8:00 AM']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
              ListTile(
                title: Text(
                  "Reminder schedule",
                  style: TextStyle(color: Colors.green),
                ),
                subtitle: Text("Change when reminders are sent for you and others who have access to your account."),
              ),
              ListTile(
                title: Text("Morning"),
                trailing: Text("8:00 AM"),
                leading: Image.network('https://cdn.iconscout.com/icon/free/png-256/free-morning-2933485-2429220.png', width: 40), // Replace with actual morning icon URL
              ),
              // ... Repeat for Midday, Evening, Bedtime, etc.
              SwitchListTile(
                title: Text("Alert when time zone changes"),
                value: timeZoneAlert,
                onChanged: (bool value) {
                  setState(() {
                    timeZoneAlert = value;
                  });
                },
              ),
              // ... Include any additional settings and switches as necessary
            ],
          ),
        ],
      ),
    );
  }
}
