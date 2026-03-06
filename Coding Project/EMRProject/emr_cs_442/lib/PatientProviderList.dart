import 'package:flutter/material.dart';

class PatientProviderList extends StatelessWidget {
  final String pageTitle;

  PatientProviderList({required this.pageTitle});

  final List<Map<String, String>> providers = [
    {
      "image": "https://www.nch.org/wp-content/uploads/saju-abraham-1-480x480.jpg",
      "name": "Saju, Abraham, M.D.",
      "specialty": "Neurology",
      "distance": "2.6 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/ashley-abraham-480x480.jpg",
      "name": "Ashley, Abraham, M.D.",
      "specialty": "Obstetrics & Gynecology",
      "distance": "4.4 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/sharon-abraham-headshot-480x480.jpg",
      "name": "Sharon, Abraham, APN-CNP",
      "specialty": "Pediatric",
      "distance": "2.6 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/mohammad-abtahi-480x480.jpg",
      "name": "Mohammad, Abtahi, M.D.",
      "specialty": "Pain Medicine",
      "distance": "3.3 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/jibran-ahmed-480x480.jpg",
      "name": "Jibran, Ahmed, M.D.",
      "specialty": "Family Medicine",
      "distance": "18.2 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/Syed-Ahmed-480x480.jpg",
      "name": "Syed S. Ahmed, M.D.",
      "specialty": "Anesthesiology",
      "distance": "4.0 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/Ahmed-Nida-4769-480x480.jpg",
      "name": "Nida, Ahmed, M.D.",
      "specialty": "Podiatrist-Foot Surgery",
      "distance": "4.0 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/mukesh-ahluwalia-1-480x480.jpg",
      "name": "Mukesh K. Ahluwalia, M.D.",
      "specialty": "Sleep Medicine",
      "distance": "18.2 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/catherine-ahn-480x480.jpg",
      "name": "Catherine, Ahn, M.D.",
      "specialty": "Anesthesiology",
      "distance": "4.0 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
    {
      "image": "https://www.nch.org/wp-content/uploads/chong-h-ahn-480x480.jpg",
      "name": "Chong H. Ahn, M.D.",
      "specialty": "Internal Medicine",
      "distance": "3.3 mi",
      "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: ListView.builder(
        itemCount: providers.length,
        itemBuilder: (context, index) {
          var provider = providers[index];
          return Container(
            margin: const EdgeInsets.all(8.0),
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(provider["image"]!),
                  radius: 30,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min, // Adjusted to ensure content fits
                    children: [
                      Text(
                        provider["name"]!,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
                      ),
                      Text(provider["specialty"]!),
                      SizedBox(height: 10), // Replaced Spacer with SizedBox for better control
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Image.network(provider["mapLogo"]!, width: 20, height: 20),
                          SizedBox(width: 5),
                          Text(provider["distance"]!),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
