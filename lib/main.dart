import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Listing App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MovieList(),
    );
  }
}

class MovieList extends StatelessWidget {
  const MovieList({super.key});

  //ang function nga e passed as a parameter
  void playMovie(BuildContext context, String title, String genre) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("You're watching $title – $genre"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> movies = [
      {'title': 'Inception', 'genre': 'Sci-Fi'},
      {'title': 'Frozen II', 'genre': 'Animation'},
      {'title': 'The Dark Knight', 'genre': 'Action'},
      {'title': 'Titanic', 'genre': 'Romance'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie List'),
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          //ipassa ang function as parameter
          return MovieItem(
            title: movie['title']!,
            genre: movie['genre']!,
            onPlay: (title, genre) => playMovie(context, title, genre),
          );
        },
      ),
    );
  } 
}

class MovieItem extends StatelessWidget {
  final String title;
  final String genre;
  final Function(String, String) onPlay; //ang function parameter

  const MovieItem({
    super.key,
    required this.title,
    required this.genre,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.movie),
      title: Text(title),
      subtitle: Text(genre),
      trailing: ElevatedButton(
        onPressed: () => onPlay(title, genre), //gamiton ang function parameter
        child: const Text('Play'),
      ),
    );
  }
}
