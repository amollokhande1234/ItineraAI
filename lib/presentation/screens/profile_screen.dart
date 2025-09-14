import 'package:flutter/material.dart';
import 'package:itineraai/consts/color.dart';

import 'package:itineraai/presentation/widgets/customAppBar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20),
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              customAppBar('Profile', context, appBarShow: false),
              const SizedBox(height: 30),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 40,
                            child: CircleAvatar(
                              backgroundColor: primaryColor,
                              child: Text(
                                'S',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shubham S.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'shubham.s@gmail.com',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Divider(color: Colors.grey.shade300),
                      SizedBox(height: 10),
                      progressContainer(
                        'Request Tokens',
                        '100/1000',
                        100 / 1000,
                        color: primaryColor,
                      ),
                      SizedBox(height: 15),
                      progressContainer(
                        'Response Tokens',
                        '75/1000',
                        75 / 1000,
                        color: Colors.red,
                      ),
                      SizedBox(height: 15),
                      totalCost('Total Cost', 0.07),
                      // LinearProgressIndicator(value: 0.5),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget progressContainer(
  String leading,
  String trailing,
  double value, {
  Color? color,
}) {
  return Container(
    decoration: BoxDecoration(
      color: lightGray,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                leading,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Text(
                trailing,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          SizedBox(
            height: 8, // desired height
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20), // rounded corners
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.white,
                borderRadius: BorderRadius.circular(20),
                valueColor: AlwaysStoppedAnimation<Color>(
                  color ?? primaryColor,
                ), // progress color
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget totalCost(String leading, double amount) {
  return Container(
    height: 56,
    decoration: BoxDecoration(
      color: lightGray,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                leading,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Text(
                "\$$amount \USD",
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
