import 'package:flutter/material.dart';

class PatientFindLocation extends StatelessWidget {
  final String pageTitle;

  PatientFindLocation({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    const String fixedImageUrl = 'https://previews.123rf.com/images/arrow/arrow1508/arrow150800004/43651577-hospital-map-pointer-location-destination-on-map.jpg';

    final List<Map<String, dynamic>> hospitals = [
      {
        "image": "https://www.saintlukeskc.org/sites/default/files/2019-01/DSC_5180_web.jpg", // Placeholder - replace with actual hospital image link
        "name": "Advanced Women Healthcare",
        "address": "880 W Central Rd, Arlington Heights, IL",
        "phone": "(847) 618-0730",
        "distance": "3.9 mi",
        "phoneLogo": "https://seeklogo.com/images/P/phone-logo-CA0ABEDEEB-seeklogo.com.png", // Placeholder - replace with actual phone logo link
        "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg", // Placeholder - replace with actual map logo link
      },

      {
        "image": "https://www.evidentlycochrane.net/wp-content/uploads/2022/03/iStock-1312706413.jpg", // Placeholder - replace with actual hospital image link
        "name": "Advanced Therapeutic Endoscopy",
        "address": "733 W Golf Rd, Rolling Meadows, IL",
        "phone": "(847) 722-4834",
        "distance": "8.1 mi",
        "phoneLogo": "https://seeklogo.com/images/P/phone-logo-CA0ABEDEEB-seeklogo.com.png", // Placeholder - replace with actual phone logo link
        "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg", // Placeholder - replace with actual map logo link
      },

      {
        "image": "https://images.unsplash.com/photo-1626315869436-d6781ba69d6e?q=80&w=1000&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8aG9zcGl0YWwlMjBidWlsZGluZ3xlbnwwfHwwfHx8MA%3D%3D", // Placeholder - replace with actual hospital image link
        "name": "Advanced Women Healthcare",
        "address": "323 W Kedzie Ave, Chicago, IL",
        "phone": "(773) 721-8652",
        "distance": "4.8 mi",
        "phoneLogo": "https://seeklogo.com/images/P/phone-logo-CA0ABEDEEB-seeklogo.com.png", // Placeholder - replace with actual phone logo link
        "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg", // Placeholder - replace with actual map logo link
      },

      {
        "image": "https://www.saintlukeskc.org/sites/default/files/2019-01/DSC_5180_web.jpg", // Placeholder - replace with actual hospital image link
        "name": "Advanced Women Healthcare",
        "address": "925 E Higgins Rd, Rosemont, IL",
        "phone": "(312) 889-4756",
        "distance": "2.9 mi",
        "phoneLogo": "https://seeklogo.com/images/P/phone-logo-CA0ABEDEEB-seeklogo.com.png", // Placeholder - replace with actual phone logo link
        "mapLogo": "https://static.vecteezy.com/system/resources/thumbnails/000/583/611/small/location.jpg", // Placeholder - replace with actual map logo link
      },
      // Add more hospital entries as needed
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              fixedImageUrl,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover, // Ensures the image covers the area without distortion
            ),
            ...hospitals.map((hospital) => Container(
              margin: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch column content to fit the container
                children: [
                  ClipRRect( // Clip the image with rounded corners
                    borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                    child: Image.network(
                      hospital["image"]!,
                      height: 150,
                      fit: BoxFit.cover, // Ensures the image covers the area without distortion
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hospital["name"]!,
                          style: TextStyle(fontSize: 18, color: Colors.blue, fontWeight: FontWeight.bold),
                        ),
                        Text(hospital["address"]!),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.network(hospital["phoneLogo"]!, width: 24, height: 24),
                                SizedBox(width: 8),
                                Text(hospital["phone"]!),
                              ],
                            ),
                            Row(
                              children: [
                                Text(hospital["distance"]!),
                                SizedBox(width: 8),
                                Image.network(hospital["mapLogo"]!, width: 24, height: 24),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}
