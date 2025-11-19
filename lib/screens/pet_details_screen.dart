import 'package:flutter/material.dart';
import '../models/pet.dart';

class PetDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    
    final Pet pet = ModalRoute.of(context)!.settings.arguments as Pet;

    return Scaffold(
      appBar: AppBar(
        title: Text(pet.name),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(pet.imageUrl),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Breed: ${pet.breed}', style: TextStyle(fontSize: 22)),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                
                Navigator.pushNamed(context, '/adopt');
              },
              child: Text("Adopt ${pet.name}"),
            ),
          ),
        ],
      ),
    );
  }
}
