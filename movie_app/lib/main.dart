import 'package:flutter/material.dart';
import 'package:movie_app/pages/movie_details_screen.dart';
import 'package:movie_app/providers/movie_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (BuildContext context) => MovieProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    Provider.of<MovieProvider>(context, listen: false).loadMovies(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final movieData = Provider.of<MovieProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Movie')),
      body: Center(
        child: ListView.builder(
          itemCount: movieData.movieList.length,
          itemBuilder: (context, index) {
            final movie = movieData.movieList[index];
            // return Card(child: Center(child: Text(movies[index])));
            //     return ListTile(
            //       trailing: Icon(Icons.sunny),
            //       subtitle: Text("Sub"),
            //       title:Text(movie.title),
            //       leading: CircleAvatar(
            //
            //         child: Text(movie.title[0]),
            //       ),
            //     );

            return Card(
              child: ExpansionTile(
                title: Text(movie.title),
                subtitle: Text("Director: ${movie.director}"),
                leading: CircleAvatar(child: Text(movie.title[0])),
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
          },
        ),
      ),
    );
  }
}
