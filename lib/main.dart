import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:web77/currency.dart';
import 'package:web77/search.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyAN69oxt-QojFQycCT_zCpoYNHRrJ-Z1EM",
      projectId: "test-72244",
      messagingSenderId: "779584823278",
      appId: "1:779584823278:web:ef501047cbf5a3a6e9b8ff",
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:SearchPage(),
    );
  }
}



