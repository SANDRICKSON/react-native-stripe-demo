class Movie {
  final String title;
  final String year;
  final String rated;
  final String released;
  final String runtime;
  final String genre;
  final String director;
  final String writer;
  final String actors;
  final String plot;
  final String language;
  final String country;
  final String awards;
  final String poster;
  final String metascore;

  // ახალი ფილდები
  final String imdbRating;
  final String imdbVotes;
  final String imdbId;
  final String type;
  final String response;
  final List<String> images;

  Movie({
    required this.title,
    required this.year,
    required this.rated,
    required this.released,
    required this.runtime,
    required this.genre,
    required this.director,
    required this.writer,
    required this.actors,
    required this.plot,
    required this.language,
    required this.country,
    required this.awards,
    required this.poster,
    required this.metascore,
    required this.imdbRating,
    required this.imdbVotes,
    required this.imdbId,
    required this.type,
    required this.response,
    required this.images,
  });

  /// 🔽 JSON → Movie
  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? '',
      year: json['year'] ?? '',
      rated: json['rated'] ?? '',
      released: json['released'] ?? '',
      runtime: json['runtime'] ?? '',
      genre: json['genre'] ?? '',
      director: json['director'] ?? '',
      writer: json['writer'] ?? '',
      actors: json['actors'] ?? '',
      plot: json['plot'] ?? '',
      language: json['language'] ?? '',
      country: json['country'] ?? '',
      awards: json['awards'] ?? '',
      poster: json['poster'] ?? '',
      metascore: json['metascore'] ?? '',
      imdbRating: json['imdbRating'] ?? '',
      imdbVotes: json['imdbVotes'] ?? '',
      imdbId: json['imdbId'] ?? '',
      type: json['type'] ?? '',
      response: json['response'] ?? '',
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : [],
    );
  }

  /// 🔼 Movie → JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'year': year,
      'rated': rated,
      'released': released,
      'runtime': runtime,
      'genre': genre,
      'director': director,
      'writer': writer,
      'actors': actors,
      'plot': plot,
      'language': language,
      'country': country,
      'awards': awards,
      'poster': poster,
      'metascore': metascore,
      'imdbRating': imdbRating,
      'imdbVotes': imdbVotes,
      'imdbId': imdbId,
      'type': type,
      'response': response,
      'images': images,
    };
  }
}
