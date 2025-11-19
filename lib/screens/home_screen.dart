import 'package:flutter/material.dart';
import '../models/pet.dart';
import '../widgets/pet_card.dart';

class HomeScreen extends StatelessWidget {
  final List<Pet> pets = [
    Pet(name: "Buddy", breed: "Golden Retriever", imageUrl: "assets/images/pet1.jpg"),
    Pet(name: "Milo", breed: "Beagle", imageUrl: "assets/images/pet2.jpg"),
    Pet(name: "Bella", breed: "Labrador", imageUrl: "assets/images/pet3.jpg"),
    Pet(name: "Lucy", breed: "Poodle", imageUrl: "assets/images/pet4.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pet Adoption System"),
      ),
      body: ListView.builder(
        itemCount: pets.length,
        itemBuilder: (context, index) {
          return PetCard(pet: pets[index]);
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            IconButton(
              icon: Icon(Icons.home),
              onPressed: () {},
            ),
            Spacer(),
            IconButton(
              icon: Icon(Icons.add),
              onPressed: () {
                Navigator.pushNamed(context, '/adopt');
              },
            ),
          ],
        ),
      ),
    );
  }
}
