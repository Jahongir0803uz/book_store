import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'book_component.dart';
import 'header_image.dart';

Widget buildBookCardContinue(BookBest books) {
  return Container(
    width: 320,
    margin: const EdgeInsets.only(right: 16),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFFCBF5FF), Colors.white],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        stops: const [0.32, 0.3],
      ),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.2),
          spreadRadius: 1,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 80,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: NetworkImage(books.coverUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                books.title,
                style:  GoogleFonts.playfairDisplay(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                books.author,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Stack(
                children: [
                  Container(
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: books.progress,
                    child: Container(
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${(books.progress * 100).toInt()}%',
                style: const TextStyle(fontSize: 12, color: Colors.black),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  side: BorderSide(color: Color(0xFF404066)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Colors.white,
                ),
                child: Text(
                  'Update Progress',
                  style: TextStyle(color: Color(0xFF404066)),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget buildBookCard(BookBest book) {
  return Card(
    color: Colors.white,
    elevation: 10,
    shadowColor: Colors.grey.shade200,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    clipBehavior: Clip.antiAlias,
    child: SizedBox(
      height: 400,
      width: 250,
      child: Column(
        children: [
          Expanded(
            child: HeaderImage(book: book,),
          )
        ],
      ),
    ),
  );
}