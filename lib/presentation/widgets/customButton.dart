import 'package:flutter/material.dart';

Widget customButton({
  String? btnName,
  IconData? leadingIcon,
  VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      // width: 329
      padding: EdgeInsets.symmetric(horizontal: 15),
      height: 58,
      decoration: BoxDecoration(
        color: Color(0xFF065F46),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade500, width: 0.5),
      ),

      child: Center(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (leadingIcon != null)
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Icon(leadingIcon, color: Colors.white, size: 18),
              ),

            Text(
              btnName ?? '',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
