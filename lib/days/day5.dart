import 'package:flutter/material.dart';

class FifthDay extends StatelessWidget {
  const FifthDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 5, 20, 5),
      child: SizedBox(
        child: Column(
          children: [
            Expanded(child: allPersons()),
            SizedBox(height: 20),
            Card(borderOnForeground: true),
            gridBoxes(),
            SizedBox(height: 10),
            Text("Hello there"),
          ],
        ),
      ),
    );
  }

  GridView gridBoxes() {
    return GridView.extent(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            maxCrossAxisExtent: 100,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            children: List.generate(
              8,
              (index) => Container(
                color: Colors.blue,
                child: Center(child: Text("Item ${index + 1}")),
              ),
            ),
          );
  }

  ListView allPersons() {
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (BuildContext context, int index) {
        return ListTile(
          leading: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(users[index].image),
          ),
          title: Text(
            users[index].name,
            style: TextStyle(fontWeight: FontWeight(600)),
          ),
          subtitle: Text(users[index].bio),
          // trailing: SizedBox(height: 10),
        );
      },
    );
  }
}

class User {
  final String name;
  final String image;
  final String timeStamp;
  final String bio;
  final String imageUrl;

  User({
    required this.name,
    required this.image,
    required this.timeStamp,
    required this.bio,
    required this.imageUrl,
  });
}

List<User> users = [
  User(
    name: "Habayo Aidan",
    image:
        "https://images.unsplash.com/photo-1665495005618-6f55e5f77a07?q=80&w=1374&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    timeStamp: "1hr",
    bio:
        "Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Proin felis ipsum, commodo sed mollis in, dapibus at dui. Morbi tempus varius tellus vitae pulvinar.",
    imageUrl:
        "https://images.unsplash.com/photo-1665495005618-6f55e5f77a07?q=80&w=1374&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
  ),
  User(
    name: "Bazizane Melina",
    image:
        "https://images.unsplash.com/photo-1528202422363-fee433d2017c?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    timeStamp: "1hr",
    bio:
        "Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Proin felis ipsum, commodo sed mollis in, dapibus at dui. Morbi tempus varius tellus vitae pulvinar.",
    imageUrl:
        "https://images.unsplash.com/photo-1528202422363-fee433d2017c?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
  ),
  User(
    name: "Maria Chimpaye",
    image:
        "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    timeStamp: "1hr",
    bio:
        "Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Proin felis ipsum, commodo sed mollis in, dapibus at dui. Morbi tempus varius tellus vitae pulvinar.",
    imageUrl:
        "https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=387&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
  ),
  User(
    name: "Huruma Mshua",
    image:
        "https://images.unsplash.com/photo-1656848222673-e07026bb242e?q=80&w=437&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    timeStamp: "1hr",
    bio:
        "Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Proin felis ipsum, commodo sed mollis in, dapibus at dui. Morbi tempus varius tellus vitae pulvinar.",
    imageUrl:
        "https://images.unsplash.com/photo-1656848222673-e07026bb242e?q=80&w=437&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
  ),
];
