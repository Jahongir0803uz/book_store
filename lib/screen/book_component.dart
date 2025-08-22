import 'package:flutter/material.dart';

class BookBest {
  final String title;
  final String author;
  final double rating;
  final double price;
  final String coverUrl;
  final Color backgroundColor;
  final String genre;
  final String description;
  final double progress;

  const BookBest({
    required this.title,
    required this.author,
    required this.rating,
    required this.price,
    required this.coverUrl,
    required this.backgroundColor,
    required this.genre,
    required this.description,
    this.progress = 0.0,
  });
}

final List<BookBest> bestsellers = [
  BookBest(
    title: 'Book of Night',
    author: 'Holly Black',
    rating: 4.0,
    price: 9.99,
    coverUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS-_eMEmPRyUzeqKC2lP2ac7ZTeb87sntjBcQ&s',
    backgroundColor: Color(0xFFF5EABD),
    genre: categories[1],
    description: descriptions[0],
    progress: 0.25,
  ),
  BookBest(
    title: 'The Wolf Den',
    author: 'Elodie Harper',
    rating: 4.8,
    price: 6.99,
    coverUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStbaCFBr3f7NP_gdrxSBJU4o--P4HDEkfhjA&s',
    backgroundColor: Color(0xFFF8C183),
    genre: categories[2],
    description: descriptions[0],
  ),
  BookBest(
    title: 'A River Enchanted',
    author: 'Rebecca Ross',
    rating: 4.5,
    price: 12.99,
    coverUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRlVE1UH2y4lmYkOqOJtcASjGlpjHrox-edyQ&s',
    backgroundColor: Color(0xFFC6E4FF),
    genre: categories[3],
    description: descriptions[0],
  ),
  BookBest(
    title: 'These Violent Delights',
    author: 'Chloe Gong',
    rating: 4.6,
    price: 8.50,
    coverUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4FYEv3yk-403HSZBYrhOqXCExV30kFzsfTA&s',
    backgroundColor: Color(0xFFFFC2BE),
    genre: categories[4],
    description: descriptions[0],
  ),
  BookBest(
    title: 'One Dark Window',
    author: 'Chloe Gong',
    rating: 4.83,
    price: 18.50,
    coverUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_Olm2HWHzm6N43CxHHrsxg2IkFPZZ7iaODQ&s',
    backgroundColor: Color(0xFFC9FFBE),
    genre: categories[1],
    description: descriptions[0],
  ),
  BookBest(
    title: 'A Day of Fallen Night',
    author: 'Samantha Shannon',
    rating: 4.83,
    price: 5.99,
    coverUrl: 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1675653942i/60766189.jpg',
    backgroundColor: Color(0xFF5FD9C0),
    genre: categories[5],
    description: descriptions[0],
    progress: 0.3,
  ),
  BookBest(
    title: 'Ninth House',
    author: 'Leigh Bardugo',
    rating: 4.83,
    price: 10.50,
    coverUrl: 'https://m.media-amazon.com/images/I/71z0EJPSqiL._UF894,1000_QL80_.jpg',
    backgroundColor: Color(0xFFC895E0),
    genre: categories[6],
    description: descriptions[0],
    progress: 0.7,
  ),
  BookBest(
    title: 'The Serpent  of Night',
    author: 'Carissa Broadbent',
    rating: 4.83,
    price: 10.50,
    coverUrl: 'https://target.scene7.com/is/image/Target/GUEST_8c9875c5-e2d6-4a3d-8fad-5c53c55aba0d',
    backgroundColor: Color(0xFFCA2B57),
    genre: categories[6],
    description: descriptions[0],
    progress: 0.5,
  ),
];

final List<String> descriptions = [
  '     Elspeth needs a monster. The monster might be her. Elspeth Spindle needs more than luck to stay safe in the eerie, mist-locked kingdom of Blunder—she needs a monster. She calls him the Nightmare, an ancient, mercurial spirit trapped in her head. He protects her. He keeps her secrets.\n'
      '     But nothing comes for free, especially magic. When Elspeth meets a mysterious highwayman on the forest road, her life takes a drastic turn. Thrust into a world of shadow and deception, she joins a dangerous quest to cure Blunder from the dark magic infecting it. And the highwayman? He just so happens to be the King’s nephew, Captain of the most dangerous men in Blunder…and guilty of high treason.\n'
      '     Together they must gather twelve Providence Cards—the keys to the cure. But as the stakes heighten and their undeniable attraction intensifies, Elspeth is forced to face her darkest secret yet: the Nightmare is slowly taking over her mind. And she might not be able to stop him.\n',
];

final List<String> categories = [
  'All',
  'Romance',
  'Sci-Fi',
  'Fantasy',
  'Classics',
  'Horror',
  'Thriller',
];