import 'package:flutter/material.dart';

void main() {
  runApp(MyFinalProjectApp());
}

class MyFinalProjectApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Movie List App",
      initialRoute: '/',
      routes: {
        '/': (context) => MovieListPage(),
        '/about': (context) => AboutPage(),
      },
    );
  }
}

class Movie {
  final String title;
  final String imageUrl;
  final String description;

  Movie({
    required this.title,
    required this.imageUrl,
    required this.description,
  });
}

class MovieListPage extends StatefulWidget {
  @override
  _MovieListPageState createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  List<Movie> movies = [
    Movie(
      title: "Inception",
      imageUrl: "https://picsum.photos/300/200?random=1",
      description: "A skilled thief enters dreams to steal secrets.",
    ),
    Movie(
      title: "The Matrix",
      imageUrl: "https://picsum.photos/300/200?random=2",
      description: "A hacker discovers the truth about reality.",
    ),
    Movie(
      title: "Interstellar",
      imageUrl: "https://picsum.photos/300/200?random=3",
      description: "A journey through space to save humanity.",
    ),
    Movie(
      title: "Avatar",
      imageUrl: "https://picsum.photos/300/200?random=4",
      description: "A marine explores a distant alien world.",
    ),
  ];

  void showDetails(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MovieDetailsPage(movie: movie)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Movie List"),
        backgroundColor: Colors.deepPurple,
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.deepPurple.shade200,
        height: 50,
        child: Center(child: Text("CC302 Final Project")),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.info),
        onPressed: () {
          Navigator.pushNamed(context, '/about');
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];

            return Card(
              elevation: 4,
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.network(
                    movie.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  movie.title,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("Tap for details"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () => showDetails(movie),
              ),
            );
          },
        ),
      ),
    );
  }
}

class MovieDetailsPage extends StatelessWidget {
  final Movie movie;

  MovieDetailsPage({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(movie.imageUrl, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 20),
            Text(
              movie.description,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About"), backgroundColor: Colors.deepPurple),
      body: Center(
        child: Text(
          "Movie List App\nCreated for CC302 Final Project",
          style: TextStyle(fontSize: 22),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
