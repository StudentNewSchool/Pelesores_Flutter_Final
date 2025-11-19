import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/pet_details_screen.dart';
import 'screens/adoption_form_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pet Adoption System',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/petDetails': (context) => PetDetailsScreen(),
        '/adopt': (context) => AdoptionFormScreen(),
      },
    );
  }
}
