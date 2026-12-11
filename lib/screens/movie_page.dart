import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';

import 'movie_card.dart';

class MoviesPage extends StatefulWidget {
  final Widget drawer;
  const MoviesPage({super.key, required this.drawer});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  List movies = [];
  int index = 0;
  String? error;

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    try {
      final response = await http.get(
        Uri.parse("https://ghibliapi.vercel.app/films"),
      );

      if (!mounted) return;
      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));

        setState(() {
          movies = data;
        });
      } else {
        throw Exception("Erreur HTTP : ${response.statusCode}");
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: widget.drawer,
      appBar: AppBar(title: const Text("Movies App")),

      body: error != null
          ? Center(child: Text(error!))
          : movies.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(15),

              child: Column(
                children: [
                  DropdownButton<int>(
                    value: index,
                    isExpanded: true,

                    items: List.generate(movies.length, (i) {
                      return DropdownMenuItem<int>(
                        value: i,
                        child: Text(movies[i]["title"]),
                      );
                    }),

                    onChanged: (value) {
                      setState(() {
                        index = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  MovieCard(
                    title: movies[index]["title"],
                    image: movies[index]["image"],
                    description: movies[index]["description"],
                  ),
                ],
              ),
            ),
    );
  }
}
