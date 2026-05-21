import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/movie.dart';
import '../models/movie_detail.dart';
import '../services/omdb_service.dart';
import '../services/favorites_service.dart';

enum SearchState { idle, loading, success, error, empty }

enum DetailState { idle, loading, success, error }

class MovieProvider extends ChangeNotifier {
  final OmdbService _omdbService = OmdbService();
  final FavoritesService _favoritesService = FavoritesService();

  // --- État de recherche ---
  List<Movie> _searchResults = [];
  SearchState _searchState = SearchState.idle;
  String _searchError = '';
  String _currentQuery = '';

  List<Movie> get searchResults => _searchResults;
  SearchState get searchState => _searchState;
  String get searchError => _searchError;

  // --- État du détail ---
  MovieDetail? _currentDetail;
  DetailState _detailState = DetailState.idle;
  String _detailError = '';

  MovieDetail? get currentDetail => _currentDetail;
  DetailState get detailState => _detailState;
  String get detailError => _detailError;

  // --- Favory ---
  List<Movie> _favorites = [];
  List<Movie> get favorites => _favorites;

  // --- Debounce ---
  Timer? _debounceTimer;

  MovieProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    _favorites = await _favoritesService.loadFavorites();
    notifyListeners();
  }

  // ──────────────────────────────────────────────
  // RECHERCHE
  // ──────────────────────────────────────────────

  /// Debounced search — — attend 500 ms après la dernière
  void onSearchChanged(String query) {
    _debounceTimer?.cancel();
    if (query.trim().isEmpty) {
      _searchResults = [];
      _searchState = SearchState.idle;
      _currentQuery = '';
      notifyListeners();
      return;
    }
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      searchMovies(query);
    });
  }

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) return;
    _currentQuery = query.trim();
    _searchState = SearchState.loading;
    _searchError = '';
    notifyListeners();

    try {
      final results = await _omdbService.searchMovies(query);
      if (results.isEmpty) {
        _searchState = SearchState.empty;
      } else {
        _searchResults = results;
        _searchState = SearchState.success;
      }
    } catch (e) {
      _searchError = e.toString();
      _searchState = SearchState.error;
    }
    notifyListeners();
  }

  void clearSearch() {
    _debounceTimer?.cancel();
    _searchResults = [];
    _searchState = SearchState.idle;
    _searchError = '';
    _currentQuery = '';
    notifyListeners();
  }

  // ──────────────────────────────────────────────
  // DETAIL
  // ──────────────────────────────────────────────

  Future<void> fetchMovieDetail(String imdbId) async {
    _detailState = DetailState.loading;
    _currentDetail = null;
    _detailError = '';
    notifyListeners();

    try {
      final detail = await _omdbService.getMovieDetail(imdbId);
      _currentDetail = detail;
      _detailState = DetailState.success;
    } catch (e) {
      _detailError = e.toString();
      _detailState = DetailState.error;
    }
    notifyListeners();
  }

  // ──────────────────────────────────────────────
  // FAVORY
  // ──────────────────────────────────────────────

  bool isFavorite(String imdbId) {
    return _favorites.any((m) => m.imdbID == imdbId);
  }

  Future<void> toggleFavorite(Movie movie) async {
    if (isFavorite(movie.imdbID)) {
      _favorites.removeWhere((m) => m.imdbID == movie.imdbID);
    } else {
      _favorites.add(movie);
    }
    notifyListeners();
    await _favoritesService.saveFavorites(_favorites);
  }

  Future<void> removeFavoriteById(String imdbId) async {
    _favorites.removeWhere((m) => m.imdbID == imdbId);
    notifyListeners();
    await _favoritesService.saveFavorites(_favorites);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}