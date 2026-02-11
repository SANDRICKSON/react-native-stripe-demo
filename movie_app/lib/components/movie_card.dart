import 'package:flutter/material.dart';
import 'package:movie_app/models/movie.dart';
import 'package:movie_app/pages/movie_details_screen.dart';

Card MovieCard(Movie movie, BuildContext context) {
  return Card(
    child: ExpansionTile(
      title: Text(movie.title),
      subtitle: Text("Director: ${movie.director}"),
      leading: CircleAvatar(
        backgroundImage: NetworkImage(movie.poster),
      ),
      children: [
        Container(
          alignment: .center,
          padding: EdgeInsets.only(left: 75),
          child: Column(
            children: [
              RichText(text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: [
                    TextSpan(
                        text: 'Released: ',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: .bold)
                    ),
                    TextSpan(
                        text: '${movie.released}: \n '
                    ),
                    TextSpan(

                        text: 'Plot: ',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: .bold)
                    ),
                    TextSpan(
                        text: '${movie.plot}: '
                    )
                  ]
              )),

              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) =>MovieDetailsScreen(movie: movie,)));
              }, child: Text('Read More'))
            ],
          ),
        )
      ],
    ),
  );
}