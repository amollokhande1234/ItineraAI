import 'package:flutter/material.dart';

Widget customTextFeild(
  String title,
  String hint,
  IconData icon, {
  IconData? trailingIcon,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        textAlign: TextAlign.start,
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.normal,
        ),
      ),
      const SizedBox(height: 15),
      Container(
        // width: 329
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: 58,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade500, width: 0.5),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 16),
            Text(
              hint,
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.normal,
              ),
            ),
            const Spacer(),
            if (trailingIcon != null) Icon(trailingIcon, color: Colors.grey),
          ],
        ),
      ),
    ],
  );
}
