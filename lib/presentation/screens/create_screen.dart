import 'package:flutter/material.dart';
import 'package:itineraai/consts/color.dart';
import 'package:itineraai/presentation/screens/follow_up_screen.dart';
import 'package:itineraai/presentation/widgets/customAppBar.dart';
import 'package:itineraai/presentation/widgets/customButton.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customAppBar('Home', context),
              const SizedBox(height: 25),
              // Creeting
              const Text(
                "Creating Itinerary...",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 25),

              // Text Field
              Container(
                // padding: const EdgeInsets.symmetric(horizontal: 18),
                height: 481,
                width: 339,
                decoration: BoxDecoration(
                  border: Border.all(color: primaryColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Day 1: Arrival in Bali & Settle in Ubud Morning: Arrive in , Airport.Transfer: Private driver to Ubud (around 1.5 hours). Accommodation: Check-in at a peaceful boutique hotel or villa in Ubud (e.g., Ubud Aura Retreat).Afternoon: Explore Ubud’s local area, walk around the tranquil rice terraces at . Evening: Dinner at Locavore (known for farm-to-table dishes in peaceful environment) gove thhis in one line ...",

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      Container(
                        // padding: EdgeInsets.symmetric(horizontal: 15),
                        height: 81,
                        decoration: BoxDecoration(
                          color: lightGray,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "📍 Open in map",
                                    style: TextStyle(
                                      color: Colors.blueAccent,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.send,
                                    color: Colors.blueAccent,
                                    size: 16,
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Mumbai to Bali, Indonesia | 11hrs 5mins",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Button
              customButton(
                btnName: "Follow up to refine",
                leadingIcon: Icons.message,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FollowUpChatScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),

              // Offline itineraries title
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(
                      Icons.download_done_sharp,
                      color: Colors.black,
                      size: 18,
                    ),
                  ),

                  Text(
                    'Save Offline',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
