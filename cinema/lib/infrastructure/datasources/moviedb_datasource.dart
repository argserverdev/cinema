import 'package:dio/dio.dart';

import 'package:cinema/config/constants/environment.dart';
import 'package:cinema/domain/datasources/movies_datasource.dart';

import 'package:cinema/domain/entities/movie.dart';
import 'package:cinema/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:cinema/infrastructure/mappers/movie_mapper.dart';

class MoviedbDatasource extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get('/movie/now_playing');
    final movieDbResponse = MovieDbResponse.fromJson(response.data);

    final List<Movie> movies = movieDbResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }
}
