import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:southsea_cinema/models/movie.dart';

class MovieRepository {
  List<Movie>? _cachedMovies;

  List<Movie> getMovies() {
    final List<Movie>? cachedMovies = _cachedMovies;
    if (cachedMovies != null) {
      return cachedMovies;
    }

    return const [
      Movie(
        id: 'top-gun-maverick',
        title: 'Top Gun: Maverick',
        synopsis: 'Captain Pete "Maverick" Mitchell returns after more '
            'than 30 years as a top Navy aviator to train an elite group '
            'of Top Gun graduates for a dangerous, low-altitude strike '
            'on an unsanctioned foreign uranium enrichment plant.',
        ageRating: '12A',
        screeningTime: 'Wednesday 25 Nov 2026, 15:00',
        price: 10.00,
        posterPath: 'assets/images/topgunmaverickposter.jpeg',
      ),
      Movie(
        id: 'godzilla-minus-one',
        title: 'Godzilla Minus One',
        synopsis: 'Set in post-World War II Japan, Godzilla Minus One '
            'follows Kōichi Shikishima, a disgraced former kamikaze '
            'pilot paralyzed by his guilt of surviving, where he steps '
            'up to defend his country when a giant radiation-mutated '
            'Godzilla attacks.',
        ageRating: '12A',
        screeningTime: 'Thursday 26 Nov 2026, 12:00',
        price: 10.00,
        posterPath: 'assets/images/godzillaposter.jpeg',
      ),
    ];
  }

  Future<List<Movie>> loadMoviesFromAsset({
    String assetPath = 'assets/data/movies.json',
  }) async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final dynamic decodedData = jsonDecode(jsonString);
    final List<dynamic> jsonList = decodedData as List<dynamic>;
    final List<Movie> loadedMovies = [];

    for (final dynamic item in jsonList) {
      final Map<String, dynamic> itemMap = item as Map<String, dynamic>;
      final Movie movie = Movie.fromJson(itemMap);
      loadedMovies.add(movie);
    }

    _cachedMovies = loadedMovies;
    return loadedMovies;
  }

  Movie? getMovieById(String id) {
    for (final Movie movie in getMovies()) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}
