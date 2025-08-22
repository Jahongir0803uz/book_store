import 'package:flutter/material.dart';

class Rating extends StatelessWidget {
  final double rating;
  const Rating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Color(0xFFFFF8E0),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        children: [
          Icon(Icons.star, color: Color(0xFFFCC400), size: 20),
          SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}