import 'package:flutter/material.dart';
import 'package:itineraai/consts/color.dart';
import 'package:itineraai/presentation/widgets/customAppBar.dart';

class FollowUpChatScreen extends StatelessWidget {
  const FollowUpChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              customAppBar('7 days in Bali...', context),
              const SizedBox(height: 25),

              Expanded(
                child: ListView.builder(
                  itemCount: 10, // example count
                  itemBuilder: (context, index) {
                    return reciverChatContainer();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: customMessageSend(),
      ),
    );
  }
}

Widget yourChatContainer({String? title}) {
  return Container(
    decoration: BoxDecoration(
      color: lightGray,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(
      padding: EdgeInsets.all(15),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                height: 24,
                child: CircleAvatar(
                  backgroundColor: primaryColor,
                  child: const Text("S", style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'You',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          /// msg
          Text(
            title ??
                '7 days in Bali next April, 3 people, mid-range budget, wanted to explore less populated areas, it should be a peaceful trip!',
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.copy, size: 12, color: Colors.grey),
              SizedBox(width: 10),
              Text(
                'Copy',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget reciverChatContainer({String? title}) {
  return Padding(
    padding: const EdgeInsets.only(top: 10.0),
    child: Container(
      decoration: BoxDecoration(
        color: lightGray,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 13,
                  backgroundColor: Colors.amber,
                  child: Icon(Icons.message, color: Colors.white, size: 12),
                ),
                const SizedBox(width: 10),
                Text(
                  'Itinera AI',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            /// msg
            Text(
              title ??
                  'Day 1: Arrival in Bali & Settle in Ubud Morning: Arrive in Bali, Denpasar Airport.Transfer: Private driver to Ubud (around 1.5 hours). Accommodation:  Check-in at a peaceful boutique hotel or villa in Ubud (e.g., Ubud Aura Retreat or Komaneka at Bisma ). Afternoon: Explore Ubud’s local area, walk around the tranquil rice terraces at Tegallalang. Evening: Dinner at Locavore (known for farm-to-table dishes in a peaceful setting).',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                customSmallIcons('Copy', Icons.copy),
                customSmallIcons('Save Offline', Icons.send),
                customSmallIcons('Regenerate', Icons.refresh),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget customSmallIcons(String title, IconData icon) {
  return Row(
    children: [
      Icon(icon, size: 12, color: Colors.grey),
      SizedBox(width: 10),
      Text(
        title,
        style: TextStyle(
          color: Colors.grey,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

Widget customMessageSend() {
  return Container(
    height: 60,
    decoration: BoxDecoration(color: Colors.transparent),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: primaryColor, width: 1.5),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    'Follow up to refine',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Spacer(),
                  Image.asset('assets/logos/mic.png'),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(width: 0.5),
          ),
          child: Icon(Icons.send, color: Colors.white, size: 24),
        ),
      ],
    ),
  );
}
