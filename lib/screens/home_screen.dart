// import 'package:flutter/material.dart';
// import 'detail_screen.dart'; // Make sure you have this screen
// import 'package:cloud_firestore/cloud_firestore.dart';
//
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   String query = "";
//
//   final List<Map<String, dynamic>> places = [
//     {"name": "Green Hills", "image": "assets/images/green.jpg", "rating": 4.5},
//     {"name": "Nature View", "image": "assets/images/nature.jpg", "rating": 4.8},
//     {"name": "Alone Tree", "image": "assets/images/alone.jpg", "rating": 4.1},
//     {"name": "Temple", "image": "assets/images/god.jpg", "rating": 4.2},
//     {"name": "Ganesh Idol", "image": "assets/images/ganesh.jpg", "rating": 4.7},
//     {"name": "Ganesh Idol", "image": "assets/images/ganesh.jpg", "rating": 4.7},
//     {"name": "Ganesh Idol", "image": "assets/images/ganesh.jpg", "rating": 4.7},
//     {"name": "Ganesh Idol", "image": "assets/images/ganesh.jpg", "rating": 4.7},
//
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     // Filtered list based on search
//     List<Map<String, dynamic>> filteredPlaces = [];
//     for (var place in places) {
//       if (place["name"].toLowerCase().contains(query.toLowerCase())) {
//         filteredPlaces.add(place);
//       }
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Explore Places',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontStyle: FontStyle.italic,
//             color: Colors.black,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.grey,
//       ),
//
//       body: Column(
//         children: <Widget>[
//           // 🔹 Search Bar
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               decoration: const InputDecoration(
//                 hintText: 'Search here',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(),
//               ),
//               onChanged: (value) {
//                 setState(() {
//                   query = value;
//                 });
//               },
//             ),
//           ),
//
//
//
//           // 🔹 Grid of places
//           Expanded(
//             child: GridView.count(
//               crossAxisCount: 3,
//               crossAxisSpacing: 8,
//               mainAxisSpacing: 8,
//               padding: const EdgeInsets.all(8),
//               childAspectRatio: 0.8,
//               children: [
//                 for (var place in filteredPlaces)
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => DetailScreen(place: place),
//                         ),
//                       );
//                     },
//                     child: Card(
//                       child: Column(
//                         children: [
//                           // Image
//                           Expanded(
//                             child: Image.asset(
//                               place["image"],
//                               fit: BoxFit.cover,
//                               width: double.infinity,
//                             ),
//                           ),
//                           // Name
//                           Text(
//                             place["name"],
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 14,
//                             ),
//                           ),
//                           // Rating
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Icon(Icons.star, color: Colors.orange, size: 16),
//                               Text(
//                                 place["rating"].toString(),
//                                 style: const TextStyle(fontSize: 12),
//                               ),
//
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:travel_place_app/screens/detail_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = "";

  final List<Map<String, dynamic>> places = [
    {"name": "Green Hills", "image": "assets/images/green.jpg", "rating": 4.5},
    {"name": "Nature View", "image": "assets/images/nature.jpg", "rating": 4.8},
    {"name": "Alone Tree", "image": "assets/images/alone.jpg", "rating": 4.1},
    {"name": "Temple", "image": "assets/images/god.jpg", "rating": 4.2},
    {"name": "Ganesh Idol", "image": "assets/images/ganesh.jpg", "rating": 4.7},
  ];

  @override
  Widget build(BuildContext context) {
    // Filtered list based on search
    List<Map<String, dynamic>> filteredPlaces = [];
    for (var place in places) {
      if (place["name"].toLowerCase().contains(query.toLowerCase())) {
        filteredPlaces.add(place);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Explore Places',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),

      body: Column(
        children: <Widget>[
          // 🔹 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search here',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),

          // 🔹 Grid of places
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              padding: const EdgeInsets.all(8),
              childAspectRatio: 0.8,
              children: [
                for (var place in filteredPlaces)
                  GestureDetector(
                    onTap: () {
                      // ✅ Save place to Firestore in background
                      FirebaseFirestore.instance.collection("places").add({
                        "name": place["name"],
                        "image": place["image"],
                        "rating": place["rating"],
                        "timestamp": FieldValue.serverTimestamp(),
                      }).catchError((error) {
                        print("❌ Failed to save place: $error");
                      });

                      // ✅ Navigate immediately
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(place: place),
                        ),
                      );
                    },
                    child: Card(
                      child: Column(
                        children: [
                          // Image
                          Expanded(
                            child: Image.asset(
                              place["image"],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                          // Name
                          Text(
                            place["name"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          // Rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.orange, size: 16),
                              Text(
                                place["rating"].toString(),
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
