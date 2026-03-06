import 'package:flutter/material.dart';

class PatientLinkAccounts extends StatefulWidget {
  final String pageTitle;

  PatientLinkAccounts({required this.pageTitle});

  @override
  _PatientLinkAccountsState createState() => _PatientLinkAccountsState();
}

class _PatientLinkAccountsState extends State<PatientLinkAccounts> {
  List<Map<String, String>> organizations = [
    {"name": "General Hospital", "address": "123 Main St, Springfield"},
    {"name": "City Health Clinic", "address": "456 Center Rd, Metro City"},
    {"name": "Downtown Medical Center", "address": "789 Downtown Ave, Gotham"},
  ];

  // List to track linked organizations
  List<Map<String, String>> linkedOrganizations = [];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.pageTitle),
          bottom: TabBar(
            tabs: [
              Tab(text: "Discover"),
              Tab(text: "Linked Accounts"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildDiscoverTab(),
            _buildLinkedAccountsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscoverTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "You can now use NCH MyChart to view your health information from other organizations where you and your family have records.\n\nDiscover accounts to link",
              style: TextStyle(fontSize: 16),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: "Search for city, state, or zipcode",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(), // to disable ListView's scrolling
            itemCount: organizations.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(organizations[index]["name"]!),
                subtitle: Text(organizations[index]["address"]!),
                trailing: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      // Add the organization to linkedOrganizations and remove from discover list
                      linkedOrganizations.add(organizations[index]);
                      organizations.removeAt(index);
                    });
                  },
                  child: Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal, // Button color
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLinkedAccountsTab() {
    if (linkedOrganizations.isEmpty) {
      return Center(
        child: Text("No accounts linked yet."),
      );
    } else {
      return ListView.builder(
        itemCount: linkedOrganizations.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(linkedOrganizations[index]["name"]!),
            subtitle: Text(linkedOrganizations[index]["address"]!),
          );
        },
      );
    }
  }
}
