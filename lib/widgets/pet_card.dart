import 'package:flutter/material.dart';
import '../models/pet.dart';

class PetCard extends StatelessWidget {
  final Pet pet;

  PetCard({required this.pet});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      child: ListTile(
        leading: Image.asset(pet.imageUrl, width: 50, height: 50),
        title: Text(pet.name),
        subtitle: Text(pet.breed),
        onTap: () {
          
          Navigator.pushNamed(
            context,
            '/petDetails',
            arguments: pet, 
          );
        },
      ),
    );
  }
}
