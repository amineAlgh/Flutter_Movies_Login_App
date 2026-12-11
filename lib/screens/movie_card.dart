import 'package:flutter/material.dart';

class MovieCard extends StatelessWidget {
  final String title;
  final String image;
  final String description;

  const MovieCard({
    super.key,
    required this.title,
    required this.image,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Column(
          children: [
            Image.network(image, width: double.infinity, fit: BoxFit.cover),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(description),
          ],
        ),
      ),
    );
  }
}

