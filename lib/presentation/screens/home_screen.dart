import 'package:flutter/material.dart';
import 'package:itineraai/consts/color.dart';
import 'package:itineraai/presentation/screens/create_screen.dart';
import 'package:itineraai/presentation/widgets/customButton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Top greeting
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Hey Shubham ",
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 24,
                          ),
                        ),
                        const TextSpan(
                          text: "👋",
                          style: TextStyle(fontSize: 24),
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: primaryColor,
                    child: const Text(
                      "S",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Question
              const Text(
                "What’s your vision\nfor this trip?",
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
                padding: const EdgeInsets.symmetric(horizontal: 18),
                height: 120,
                decoration: BoxDecoration(
                  border: Border.all(color: primaryColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        maxLines: null,
                        decoration: const InputDecoration(
                          hintText:
                              "7 days in Bali next April, 3 people, mid-range budget, wanted to explore less populated areas, it should be a peaceful trip!",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 4.0, bottom: 8),
                        child: Icon(Icons.mic, color: primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Button
              customButton(
                btnName: "Create My Itinerary",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CreateScreen()),
                  );
                },
              ),
              const SizedBox(height: 30),

              // Offline itineraries title
              const Text(
                "Offline Saved Itineraries",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),

              // Offline itineraries list
              Expanded(
                child: ListView(
                  children: [
                    offlineItem(
                      "Japan Trip, 20 days vacation, explore kyoto...",
                    ),
                    offlineItem(
                      "India Trip, 7 days work trip, suggest affordable stays...",
                    ),
                    offlineItem(
                      "Europe trip, include Paris, Berlin, Dortmund...",
                    ),
                    offlineItem("Two days weekend getaway to somewhere..."),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget offlineItem(String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 10, color: Colors.lightGreen),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
