// import 'package:flutter/material.dart';
// import 'package:table_calendar/table_calendar.dart';
//
// // Appointment scheduling page with a dynamic page title
// class PatientScheduleAppointmentPage extends StatefulWidget {
//   final String pageTitle;
//   final String username;
//
//   PatientScheduleAppointmentPage({required this.pageTitle, required this.username});
//
//   @override
//   _PatientScheduleAppointmentPageState createState() => _PatientScheduleAppointmentPageState();
// }
//
// class _PatientScheduleAppointmentPageState extends State<PatientScheduleAppointmentPage> {
//   late CalendarFormat _calendarFormat;
//   late DateTime _focusedDay;
//   DateTime? _selectedDay;
//   String? _selectedTimeSlot;
//
//   @override
//   void initState() {
//     super.initState();
//     _calendarFormat = CalendarFormat.month;
//     _focusedDay = DateTime.now();
//     _selectedDay = null;
//     _selectedTimeSlot = null;
//   }
//
//   List<String> _timeSlots = [
//     '7:00 AM',
//     '8:00 AM',
//     '9:00 AM',
//     '10:00 AM',
//     '11:00 AM',
//     '12:00 PM',
//     '1:00 PM',
//     '2:00 PM',
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.pageTitle), // Use pageTitle from the widget
//       ),
//       body: Column(
//         children: [
//           TableCalendar(
//             firstDay: DateTime.utc(DateTime.now().year, 1, 1),
//             lastDay: DateTime.utc(DateTime.now().year, 12, 31),
//             focusedDay: _focusedDay,
//             calendarFormat: _calendarFormat,
//             onDaySelected: (selectedDay, focusedDay) {
//               setState(() {
//                 _selectedDay = selectedDay;
//                 _focusedDay = focusedDay;
//                 _selectedTimeSlot = null; // Reset time slot selection
//               });
//             },
//             selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//             enabledDayPredicate: (day) =>
//             day.isAfter(DateTime.now().subtract(const Duration(days: 1))) &&
//                 day.weekday != DateTime.saturday &&
//                 day.weekday != DateTime.sunday,
//           ),
//           if (_selectedDay != null)
//             Expanded(
//               child: ListView.builder(
//                 itemCount: _timeSlots.length,
//                 itemBuilder: (context, index) {
//                   return ListTile(
//                     title: Text(_timeSlots[index]),
//                     leading: Radio(
//                       value: _timeSlots[index],
//                       groupValue: _selectedTimeSlot,
//                       onChanged: (String? value) {
//                         setState(() {
//                           _selectedTimeSlot = value;
//                         });
//                       },
//                     ),
//                   );
//                 },
//               ),
//             ),
//           if (_selectedTimeSlot != null)
//             ElevatedButton(
//               onPressed: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => AlertDialog(
//                     content: Text('Your appointment was scheduled successfully for $_selectedDay at $_selectedTimeSlot.'),
//                     actions: <Widget>[
//                       TextButton(
//                         child: Text('OK'),
//                         onPressed: () {
//                           Navigator.of(context).pop(); // Close the dialog
//                           setState(() {
//                             // Optionally reset the state
//                             _selectedDay = null;
//                             _selectedTimeSlot = null;
//                           });
//                         },
//                       ),
//                     ],
//                   ),
//                 );
//               },
//               child: Text('Submit'),
//             ),
//         ],
//       ),
//     );
//   }
// }
//

import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:hive/hive.dart';

// Appointment scheduling page with a dynamic page title
class PatientScheduleAppointmentPage extends StatefulWidget {
  final String pageTitle;
  final String username;

  PatientScheduleAppointmentPage({required this.pageTitle, required this.username});

  @override
  _PatientScheduleAppointmentPageState createState() => _PatientScheduleAppointmentPageState();
}

class _PatientScheduleAppointmentPageState extends State<PatientScheduleAppointmentPage> {
  late CalendarFormat _calendarFormat;
  late DateTime _focusedDay;
  DateTime? _selectedDay;
  String? _selectedTimeSlot;

  @override
  void initState() {
    super.initState();
    _calendarFormat = CalendarFormat.month;
    _focusedDay = DateTime.now();
    _selectedDay = null;
    _selectedTimeSlot = null;
  }

  List<String> _timeSlots = [
    '7:00 AM',
    '8:00 AM',
    '9:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM',
    '1:00 PM',
    '2:00 PM',
  ];

  void _scheduleAppointment() async {
    if (_selectedDay != null && _selectedTimeSlot != null) {
      // Open Hive box
      final box = await Hive.openBox(widget.username);

      // Add appointment to Hive box
      box.put('appointment', '$_selectedDay at $_selectedTimeSlot');

      // Show dialog with the message
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text('Your appointment was scheduled successfully for $_selectedDay at $_selectedTimeSlot.'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                setState(() {
                  // Optionally reset the state
                  _selectedDay = null;
                  _selectedTimeSlot = null;
                });
              },
            ),
          ],
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pageTitle), // Use pageTitle from the widget
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(DateTime.now().year, 1, 1),
            lastDay: DateTime.utc(DateTime.now().year, 12, 31),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
                _selectedTimeSlot = null; // Reset time slot selection
              });
            },
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            enabledDayPredicate: (day) =>
            day.isAfter(DateTime.now().subtract(const Duration(days: 1))) &&
                day.weekday != DateTime.saturday &&
                day.weekday != DateTime.sunday,
          ),
          if (_selectedDay != null)
            Expanded(
              child: ListView.builder(
                itemCount: _timeSlots.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_timeSlots[index]),
                    leading: Radio(
                      value: _timeSlots[index],
                      groupValue: _selectedTimeSlot,
                      onChanged: (String? value) {
                        setState(() {
                          _selectedTimeSlot = value;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          if (_selectedTimeSlot != null)
            ElevatedButton(
              onPressed: _scheduleAppointment,
              child: Text('Submit'),
            ),
        ],
      ),
    );
  }
}
