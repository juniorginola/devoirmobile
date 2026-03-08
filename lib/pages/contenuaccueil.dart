// pages/contenuaccueil.dart
import 'package:flutter/material.dart';
import 'vetements.dart';

class Contenuaccueil extends StatelessWidget {
  Contenuaccueil({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 8, left: 8, bottom: 8),
      child: Column(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward,
                        size: 30,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 200,
                child: Container(
                    margin: const EdgeInsets.all(8),
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: donnee.length,
                        itemBuilder: (context, index) {
                          final data = donnee[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: Container(
                              width: 225,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              data['name'],
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            Text(data['description'],
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold)),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Text(data['devise']),
                                                SizedBox(
                                                  width: 2,
                                                ),
                                                Text(data['prix'].toString())
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          width: 95,
                                          child: ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                  backgroundColor: data['stock']
                                                      ? Colors.green
                                                      : Colors.yellow),
                                              onPressed: () {},
                                              child: Text(
                                                data['stock']
                                                    ? 'Today'
                                                    : 'delivered',
                                                style: TextStyle(
                                                    color: Colors.white),
                                              )),
                                        )
                                      ],
                                    ),
                                    Image.asset(
                                      data['image'],
                                      height: 145,
                                      width: 100,
                                      fit: BoxFit.cover,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          );
                        })),
              ),
              SizedBox(
                  height: 60,
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: 16,
                    ),
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: donnee1.length,
                        itemBuilder: (context, index) {
                          final data1 = donnee1[index];
                          return SizedBox(
                            child: Container(
                              margin: EdgeInsets.only(bottom: 16, left: 10),
                              width: 140,
                              child: ElevatedButton(
                                  style: ButtonStyle(backgroundColor:
                                      WidgetStateProperty.resolveWith<Color>(
                                          (states) {
                                    if (states.contains(WidgetState.pressed)) {
                                      return Colors.black;
                                    }
                                    if (states.contains(WidgetState.hovered)) {
                                      return Colors.grey;
                                    }
                                    return const Color(0xFFa9a59c);
                                  })),
                                  onPressed: () {},
                                  child: Text(
                                    data1,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 20),
                                  )),
                            ),
                          );
                        }),
                  ))
            ],
          ),
          SizedBox(
              // height: 16,
              child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'For you',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.arrow_forward,
                        size: 30,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 325,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: donnee2.length,
                    itemBuilder: (context, index) {
                      final data2 = donnee2[index];
                      return InkWell(
                        onTap: () async {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      Vetements(details: data2)));
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  data2['image'],
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                  bottom: 20,
                                  left: 5,
                                  right: 5,
                                  child: Container(
                                    height: 60,
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFa29688)
                                            .withValues(alpha: 0.8),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          data2['name'],
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18),
                                        ),
                                        Row(
                                          children: [
                                            Text(data2['devise'],
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 18)),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            Text(data2['price'].toString(),
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 18))
                                          ],
                                        )
                                      ],
                                    ),
                                  ))
                            ],
                          ),
                        ),
                      );
                    }),
              )
            ],
          ))
        ],
      ),
    );
  }
}
