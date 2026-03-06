import 'package:flutter/material.dart';

class PatientPersonalize extends StatelessWidget {
  final String pageTitle;

  PatientPersonalize({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Personalize',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text(
                  'Whose Records Can I View?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                DataTable(
                  columns: [
                    DataColumn(label: Text('Account Name')),
                    DataColumn(label: Text('Nickname')),
                    DataColumn(label: Text('Access Until')),
                  ],
                  rows: [
                    DataRow(cells: [
                      DataCell(Text('Muhammad Muzzammil')),
                      DataCell(Text('Muhammad')),
                      DataCell(Text('This is your own NCH MyChart account.')),
                    ]),
                  ],
                ),
                SizedBox(height: 16),
                Text(
                  'Who Can View My Record?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Coming soon...', // Placeholder for future implementation
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

