class MovieDetail {
  final String imdbID;
  final String title;
  final String year;
  final String poster;
  final String plot;
  final String actors;
  final String imdbRating;
  final String genre;
  final String director;
  final String runtime;
  final String released;

  MovieDetail({
    required this.imdbID,
    required this.title,
    required this.year,
    required this.poster,
    required this.plot,
    required this.actors,
    required this.imdbRating,
    required this.genre,
    required this.director,
    required this.runtime,
    required this.released,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      imdbID: json['imdbID'] ?? '',
      title: json['Title'] ?? 'Titre inconnu',
      year: json['Year'] ?? 'N/A',
      poster: json['Poster'] != null && json['Poster'] != 'N/A'
          ? json['Poster']
          : '',
      plot: json['Plot'] ?? 'Aucune description disponible.',
      actors: json['Actors'] ?? 'N/A',
      imdbRating: json['imdbRating'] ?? 'N/A',
      genre: json['Genre'] ?? 'N/A',
      director: json['Director'] ?? 'N/A',
      runtime: json['Runtime'] ?? 'N/A',
      released: json['Released'] ?? 'N/A',
    );
  }
}
