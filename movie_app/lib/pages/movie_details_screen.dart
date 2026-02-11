import 'package:flutter/material.dart';
import 'package:movie_app/components/movie_card.dart';
import 'package:movie_app/models/movie.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key, required this.movie});
  final Movie movie;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
      ),
      body: Container(
        child: Column(
          children: [
            MovieCard(movie, context),
            Text('Movie Posters'),
            SizedBox(
              height: 200,
              width: .infinity,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: movie.poster.length,
                  itemBuilder: (context,index){
                return Card(
                  elevation: 4.0,
                  child: Image.network(movie.poster[index],fit: .cover,),
                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
