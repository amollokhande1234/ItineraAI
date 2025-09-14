import 'package:flutter/material.dart';
import 'package:itineraai/consts/color.dart';
import 'package:itineraai/presentation/screens/profile_screen.dart';

Widget customAppBar(
  String title,
  BuildContext context, {
  VoidCallback? back,
  bool? appBarShow = true,
}) {
  return Row(
    children: [
      InkWell(
        onTap: () => Navigator.pop(context),
        child: Icon(Icons.arrow_back),
      ),
      const SizedBox(height: 10),
      Text(
        title,
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      Spacer(),
      if (appBarShow == true)
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            );
          },
          child: CircleAvatar(
            backgroundColor: primaryColor,
            child: const Text("S", style: TextStyle(color: Colors.white)),
          ),
        ),
    ],
  );
}
