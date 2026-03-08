// pages/accueil.dart
import 'package:flutter/material.dart';

import 'carte.dart';
import 'favories.dart';
import 'profil.dart';
import 'contenuaccueil.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key, required this.title});

  final String title;

  @override
  State<Accueil> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<Accueil> {
  final List<Map<String, dynamic>> donnee = [
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': true,
      'image': 'assets/images/junior.jpg',
    },
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': false,
      'image': 'assets/images/junior.jpg',
    },
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': true,
      'image': 'assets/images/junior.jpg',
    },
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': true,
      'image': 'assets/images/junior.jpg',
    },
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': true,
      'image': 'assets/images/junior.jpg',
    },
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': true,
      'image': 'assets/images/junior.jpg',
    },
    {
      'name': 'Undercover',
      'description': 'Shirt with print',
      'devise': '€',
      'prix': 264.00,
      'stock': true,
      'image': 'assets/images/junior.jpg',
    },
  ];
  final List<String> donnee1 = [
    'Favorites',
    'Following',
    'On sale',
    'Famous',
    'Wanted'
  ];
  final List<Map<String, dynamic>> donnee2 = [
    {
      'name': 'Vivienne Westwood Shirt',
      'description': 'cotton buttom down-shirt with aeb dommation',
      'couleur': 'white',
      'composition': '100%cotton',
      'saison': 'AW25',
      'pays': 'Italy',
      'price': '317.00',
      'devise': '€',
      'image': 'assets/images/junior.jpg'
    },
    {
      'name': 'Jean black',
      'description': 'habit de grande valeur',
      'couleur': 'Turquoise',
      'composition': '100%cotton',
      'saison': 'AW25',
      'pays': 'Cameroun',
      'price': '200000',
      'devise': 'xa',
      'image': 'assets/images/junior.jpg'
    },
    {
      'name': 'Vivienne Westwood Shirt',
      'description': 'cotton buttom down-shirt with aeb dommation',
      'couleur': 'white',
      'composition': '100%cotton',
      'saison': 'AW25',
      'pays': 'Italy',
      'price': '317.00',
      'devise': '€',
      'image': 'assets/images/junior.jpg'
    },
    {
      'name': 'Vivienne Westwood Shirt',
      'description': 'cotton buttom down-shirt with aeb dommation',
      'couleur': 'white',
      'composition': '100%cotton',
      'saison': 'AW25',
      'pays': 'Italy',
      'price': '317.00',
      'devise': '€',
      'image': 'assets/images/junior.jpg'
    },
    {
      'name': 'Vivienne Westwood Shirt',
      'description': 'cotton buttom down-shirt with aeb dommation',
      'couleur': 'white',
      'composition': '100%cotton',
      'saison': 'AW25',
      'pays': 'Italy',
      'price': '317.00',
      'devise': '€',
      'image': 'assets/images/junior.jpg'
    }
  ];

  int indexeCourant = 0;
  final List pages = [Contenuaccueil(), Carte(), Favories(), Profil()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 175,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Center(
            child: TextField(
              controller: TextEditingController(),
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(
                  color: const Color.fromARGB(255, 10, 10, 10),
                ),
                prefixIcon: Icon(Icons.search, color: Colors.black),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        actions: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
            ),
            child: IconButton(onPressed: () {}, icon: Icon(Icons.tune)),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8, left: 4),
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50),
              ),
              child: IconButton(onPressed: () {}, icon: Icon(Icons.flash_on)),
            ),
          ),
        ],
      ),
      body: pages[indexeCourant],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(top: 0, left: 8, right: 8, bottom: 16),
        child: SizedBox(
          height: 70,
          child: BottomNavigationBar(
            currentIndex: indexeCourant,
            onTap: (index) {
              setState(() {
                indexeCourant = index;
              });
            },
            elevation: 0,
            unselectedItemColor: const Color(0xFF7A7A7A),
            selectedItemColor: Colors.black,
            // backgroundColor: Colors.white.withValues(alpha: 0.1),
            items: [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined), label: ''),
              BottomNavigationBarItem(
                  icon: Icon(Icons.payment_outlined), label: ''),
              BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_outlined), label: ''),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person_outlined), label: '')
            ],
          ),
        ),
      ),
    );
  }
}
