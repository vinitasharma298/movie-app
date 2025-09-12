import '../models/movie_model.dart';
import '../services/movie_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieServiceProvider = Provider((ref) => MovieService());

final movieListProvider = FutureProvider<List<Movie>>((ref) {
  final service = ref.read(movieServiceProvider);
  return service.fetchMovies();
});
