// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';   // ✅ Add this
// import 'firebase_options.dart';                     // ✅ Add this
// import 'package:travel_place_app/screens/home_screen.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized(); // ✅ Required for Firebase
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform, // ✅ Initialize Firebase
//   );
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false, // removes the debug banner
//       title: 'Travel Places App',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const HomeScreen(), // initial screen of the app
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:cloud_firestore/cloud_firestore.dart'; // ✅ Add this to interact with Firestore
// import 'firebase_options.dart';
// import 'package:travel_place_app/screens/home_screen.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   // Initialize Firebase
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//
//   // Optional: Enable Firestore debug logs to see operations in console
//   FirebaseFirestore.instance.settings = const Settings(
//     persistenceEnabled: true,
//     sslEnabled: true,
//   );
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Travel Places App',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'firebase_options.dart';
import 'package:travel_place_app/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Optional: Firestore settings for debugging and offline persistence
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true, // Offline support
    sslEnabled: true,         // Secure connection
  );

  // Optional: Debug log for Firestore operations
  FirebaseFirestore.instance
      .snapshotsInSync()
      .listen((_) => debugPrint('Firestore is in sync'));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Places App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

