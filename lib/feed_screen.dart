import 'package:flutter/material.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121212),
        title: const Text('Feed', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          WorkshopCard(
            imagePath: 'assets/images/mindfulness.jpg',
            title: 'Taller de Mindfulness',
            description: 'Aprende técnicas de relajación y atención plena para reducir el estrés y mejorar el bienestar emocional.',
            date: '12 de Jul, 14:00 - 16:00',
          ),
          SizedBox(height: 16),
          WorkshopCard(
            imagePath: 'assets/images/study.jpg',
            title: 'Taller Métodos de estudio',
            description: 'Un espacio colaborativo para resolver dudas, practicar ejercicios y prepararse para examenes.',
            date: '15 de Jul, 10:00 - 12:00',
          ),
        ],
      ),
    );
  }
}

class WorkshopCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final String date;

  const WorkshopCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E1E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity, height: 150),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(description, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(icon: const Icon(Icons.favorite_border, color: Colors.white), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.comment, color: Colors.white), onPressed: () {}),
                        IconButton(icon: const Icon(Icons.bookmark_border, color: Colors.white), onPressed: () {}),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      child: const Text('Registrarme', style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}