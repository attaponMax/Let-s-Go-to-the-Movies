import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieService {
  Future<List<Movie>> fetchMovies(String query) async {
    final url =
        'https://www.omdbapi.com/?apikey=YOUR_API_KEY&s=$query';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List movies = data['Search'];

      return movies.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }
}
