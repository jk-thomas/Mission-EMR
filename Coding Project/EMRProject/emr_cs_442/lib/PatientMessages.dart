import 'package:flutter/material.dart';

class PatientMessages extends StatelessWidget {
  final String pageTitle;

  PatientMessages({required this.pageTitle});

  final List<Message> messages = [
    // Example messages - replace with actual data
    Message(
      subject: "BCBS Insurance!",
      sender: "Samantha L, RN",
      body: '''Dear Muhammad,

It’s come to our attention that Blue Cross Blue Shield of Illinois mistakenly sent a letter to patients which incorrectly stated that some Endeavor Health (formerly Northwest Community Healthcare) providers are now out of network for those patients’ healthcare plans. We ask that you please disregard that communication and note that your provider remains in network and the terms of your coverage remain unchanged.

Blue Cross Blue Shield of Illinois has assured us it is sending a letter of correction to you soon that makes it clear that your providers remain in network – and, more importantly, that you should confidently proceed with your plan to keep any upcoming appointments and seek care when and as it is needed.

Please feel free to reach out to Blue Cross Blue Shield of Illinois directly at the phone number on your Blue Cross Blue Shield of Illinois member ID card with further questions. We are advised that their call center teams have been informed of this issue and can confirm your provider’s in-network status.

We apologize for any confusion caused by this miscommunication.

Sincerely,

Your Endeavor Health Team''',
      date: "Feb 11, 2024",
      imageUrl: "https://mychart.nch.org/MyChart/en-US/images/ProviderSilhouette.png",
    ),

    Message(
      subject: "Please Call",
      sender: "Michelle F, RN",
      body: '''
Hi Muhammad, 
 
I returned your call and left you a voicemail to please call the office and ask to speak to a Triage nurse. 
If you have spam blocking on your phone, please disable it for the time being in case we need to call you back. 
 
Thank you and have a good day,
Michelle F, RN''',
      date: "January 7, 2024",
      imageUrl: "https://mychart.nch.org/MyChart/en-US/images/ProviderSilhouette.png",
    ),

    // Add more messages
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitle),
      ),
      body: messages.isNotEmpty
          ? ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          var message = messages[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(message.imageUrl),
            ),
            title: Text(message.subject, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${message.sender}\n${message.body}", maxLines: 2, overflow: TextOverflow.ellipsis),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MessageDetailPage(message: message),
                ),
              );
            },
          );
        },
      )
          : Center(child: Text("There are no more conversations to show")),
    );
  }
}

class Message {
  final String subject;
  final String sender;
  final String body;
  final String date;
  final String imageUrl;

  Message({required this.subject, required this.sender, required this.body, required this.date, required this.imageUrl});
}


class MessageDetailPage extends StatelessWidget {
  final Message message;

  MessageDetailPage({required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(message.subject),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${message.sender}, ${message.date}", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(message.body),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Implement the reply functionality
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text("Reply"),
                    content: TextField(
                      autofocus: true,
                      decoration: InputDecoration(hintText: "Type your message here"),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context); // Close the dialog
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Your response was sent")),
                          );
                        },
                        child: Text('Reply'),
                      ),
                    ],
                  ),
                );
              },
              child: Text('Reply'),
            ),
          ],
        ),
      ),
    );
  }
}
