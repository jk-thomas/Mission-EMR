import 'package:flutter/material.dart';

class PatientSecurity extends StatelessWidget {
  final String pageTitle;

  PatientSecurity({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Change Password',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Your password must be different than your NCH MyChart Username. Use a combination of numbers and letters in your password. At least one number and one letter must be used. Passwords are case sensitive.',
            ),
            SizedBox(height: 8),
            Text(
              'Password changes will take effect the next time you log in.',
            ),
            SizedBox(height: 16),
            TextFormField(
              decoration: InputDecoration(labelText: 'Current Password'),
              obscureText: true,
            ),
            SizedBox(height: 8),
            TextFormField(
              decoration: InputDecoration(labelText: 'New Password'),
              obscureText: true,
            ),
            SizedBox(height: 8),
            TextFormField(
              decoration: InputDecoration(labelText: 'Confirm New Password'),
              obscureText: true,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Password has been successfully changed.'),
                    duration: Duration(seconds: 3), // Adjust duration as needed
                  ),
                );
              },
              child: Text('Change Password'),
            ),
            SizedBox(height: 32),
            Text(
              'Two-Step Verification Settings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Two-step verification is an additional level of security to help keep your account secure—even if someone has your password.',
            ),
            SizedBox(height: 8),
            Text(
              'Remember Devices',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'When enabled, we remember the devices you have logged in with before, which further secures your account. We do this by storing a piece of information in your browser. This is not used for advertising or to track you across other websites.',
            ),
            SizedBox(height: 16),
            SwitchListTile(
              title: Text('Remember Devices'),
              value: true, // Set to true if remember devices is enabled, false otherwise
              onChanged: (value) {
                // Implement logic to enable/disable remember devices
              },
            ),
          ],
        ),
      ),
    );
  }
}



