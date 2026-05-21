class Movie {
  final String imdbID;
  final String title;
  final String year;
  final String poster;
  final String type;

  Movie({
    required this.imdbID,
    required this.title,
    required this.year,
    required this.poster,
    required this.type,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      imdbID: json['imdbID'] ?? '',
      title: json['Title'] ?? 'Titre inconnu',
      year: json['Year'] ?? 'N/A',
      poster: json['Poster'] != null && json['Poster'] != 'N/A'
          ? json['Poster']
          : '',
      type: json['Type'] ?? 'movie',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imdbID': imdbID,
      'Title': title,
      'Year': year,
      'Poster': poster,
      'Type': type,
    };
  }
}
