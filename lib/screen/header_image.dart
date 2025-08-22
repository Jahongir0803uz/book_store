import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'book_component.dart';
import 'book_one_dark.dart';
import 'rating_page.dart';

class HeaderImage extends StatelessWidget {
  final BookBest book;
  const HeaderImage({super.key, required this.book, });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.8 , 0.6],
            colors:[
              book.backgroundColor,
              Colors.white,
            ]
        ),
      ),
      padding: EdgeInsets.all(10),
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              height: 160,
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: book.backgroundColor,
                image: DecorationImage(
                  image: NetworkImage(book.coverUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  book.title,
                  style:  GoogleFonts.playfairDisplay(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                  overflow: TextOverflow.fade,
                ),
              ),
              Rating(rating: book.rating),
            ],
          ),

          // Author
          Text(
            book.author,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 12,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "\$${book.price.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
              IconButton.outlined(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return InfoScreen(book: book,);
                      },
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
              )
            ],
          ),
        ],
      ),
    );
  }
}
