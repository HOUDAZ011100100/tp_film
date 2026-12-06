import 'package:flutter/material.dart';
import 'package:tp_film/my_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Film());
  }
}

class Film extends StatelessWidget {
  Film({super.key});

  final List<Map<String, dynamic>> films = [
    {
      'titre': 'Inception',
      'annee': 2010,
      'realisateur': 'Christopher Nolan',
      'duree': 148,
      'genre': 'Science-fiction',
      'icone': Icons.rocket_launch,
      'couleur': Colors.indigo,
      'favori': false,
    },
    {
      'titre': 'Interstellar',
      'annee': 2014,
      'realisateur': 'Christopher Nolan',
      'duree': 169,
      'genre': 'Science-fiction',
      'icone': Icons.rocket_launch,
      'couleur': Colors.indigo,
      'favori': false,
    },
    {
      'titre': 'Intouchables',
      'annee': 2011,
      'realisateur': 'O. Nakache & É. Toledano',
      'duree': 112,
      'genre': 'Comédie',
      'icone': Icons.sentiment_very_satisfied,
      'couleur': Colors.orange,
      'favori': false,
    },
    {
      'titre': 'Le Fabuleux Destin d\'Amélie Poulain',
      'annee': 2001,
      'realisateur': 'Jean-Pierre Jeunet',
      'duree': 122,
      'genre': 'Comédie',
      'icone': Icons.sentiment_very_satisfied,
      'couleur': Colors.orange,
      'favori': false,
    },
    {
      'titre': 'Titanic',
      'annee': 1997,
      'realisateur': 'James Cameron',
      'duree': 194,
      'genre': 'Drame',
      'icone': Icons.theater_comedy,
      'couleur': Colors.blueGrey,
      'favori': false,
    },
    {
      'titre': 'Casablanca',
      'annee': 1942,
      'realisateur': 'Michael Curtiz',
      'duree': 102,
      'genre': 'Romance',
      'icone': Icons.favorite,
      'couleur': Colors.purple,
      'favori': false,
    },
    {
      'titre': 'Le Roi Lion',
      'annee': 1994,
      'realisateur': 'R. Allers & R. Minkoff',
      'duree': 88,
      'genre': 'Animation',
      'icone': Icons.animation,
      'couleur': Colors.pink,
      'favori': false,
    },
    {
      'titre': 'Coco',
      'annee': 2017,
      'realisateur': 'Lee Unkrich',
      'duree': 105,
      'genre': 'Animation',
      'icone': Icons.animation,
      'couleur': Colors.pink,
      'favori': false,
    },
    {
      'titre': 'Gladiator',
      'annee': 2000,
      'realisateur': 'Ridley Scott',
      'duree': 155,
      'genre': 'Action',
      'icone': Icons.local_fire_department,
      'couleur': Colors.red,
      'favori': false,
    },
    {
      'titre': 'Le Seigneur des anneaux : la Communauté de l\'anneau',
      'annee': 2001,
      'realisateur': 'Peter Jackson',
      'duree': 178,
      'genre': 'Fantasy',
      'icone': Icons.auto_awesome,
      'couleur': Colors.teal,
      'favori': false,
    },
    {
      'titre': 'Parasite',
      'annee': 2019,
      'realisateur': 'Bong Joon-ho',
      'duree': 132,
      'genre': 'Thriller',
      'icone': Icons.visibility,
      'couleur': Colors.black87,
      'favori': false,
    },
    {
      'titre': 'Jurassic Park',
      'annee': 1993,
      'realisateur': 'Steven Spielberg',
      'duree': 127,
      'genre': 'Aventure',
      'icone': Icons.explore,
      'couleur': Colors.green,
      'favori': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Benjdida Houda Film"), backgroundColor: Colors.pink),
      backgroundColor: const Color(0xFFF4EFF6),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        itemCount: films.length,
        itemBuilder: (context, index) {
          final film = films[index];
          return MyCard(
            title: film['titre'],
            subtitle: '${film['annee']} • ${film['realisateur']}',
            leftIcon: film['icone'],
            iconColor: film['couleur'],
          );
        },
      ),
    );
  }
}
