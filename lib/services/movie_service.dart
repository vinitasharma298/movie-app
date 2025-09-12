import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/movie_model.dart';

class MovieService {
  Future<List<Movie>> fetchMovies() async {
    final String response = await rootBundle.loadString('lib/dummy_data/movies.json');
    final data = json.decode(response) as List;
    return data.map((json) => Movie.fromJson(json)).toList();
  }
}
