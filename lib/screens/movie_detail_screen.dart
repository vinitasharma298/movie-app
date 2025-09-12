import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'seat_selection_screen.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(movie.posterUrl, height: 300),
            ),
            const SizedBox(height: 16),
            Text(movie.description),
            const SizedBox(height: 10),
            Text('Duration: ${movie.duration} min'),
            Text('Genres: ${movie.genres.join(', ')}'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SeatSelectionScreen(movie: movie)),
                  );
                },
                child: const Text('Book Now'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
