import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/movie.dart';
import '../models/movie_detail.dart';

class OmdbService {
  static const String _baseUrl = 'http://www.omdbapi.com/';
  late final Dio _dio;
  late final String _apiKey;

  OmdbService() {
    _apiKey = dotenv.env['OMDB_API_KEY'] ?? '';
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }

  /// Chercher des films avec le titre (s=...)
  Future<List<Movie>> searchMovies(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final response = await _dio.get('', queryParameters: {
        'apikey': _apiKey,
        's': query.trim(),
      });

      final data = response.data;

      if (data['Response'] == 'True') {
        final List<dynamic> results = data['Search'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        // "Film pas trouvé !" ou autre erreur OMDb
        return [];
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // Récupère les détails complets d'un film avec son ID IMDb (i=...)
  Future<MovieDetail> getMovieDetail(String imdbId) async {
    try {
      final response = await _dio.get('', queryParameters: {
        'apikey': _apiKey,
        'i': imdbId,
        'plot': 'full',
      });

      final data = response.data;

      if (data['Response'] == 'True') {
        return MovieDetail.fromJson(data);
      } else {
        throw Exception(data['Error'] ?? 'Film introuvable');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connexion trop lente. Vérifiez votre réseau.';
      case DioExceptionType.connectionError:
        return 'Impossible de se connecter. Vérifiez votre connexion Internet.';
      default:
        return 'Une erreur réseau est survenue.';
    }
  }
}
