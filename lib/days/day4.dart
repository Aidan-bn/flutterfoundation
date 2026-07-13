import 'package:flutter/material.dart';

class FourthDay extends StatelessWidget {
  const FourthDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.flutter_dash)),
          IconButton(onPressed: (){}, icon: Icon(Icons.energy_savings_leaf)),
          IconButton(onPressed: (){}, icon: Icon(Icons.push_pin)),
          IconButton(onPressed: (){}, icon: Icon(Icons.class_outlined)),
          IconButton(onPressed: (){}, icon: Icon(Icons.dashboard)),
          IconButton(onPressed: (){}, icon: Icon(Icons.chair)),
        ],
        leading: Icon(Icons.menu),
        elevation: 10,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView(
          physics: BouncingScrollPhysics(),
          children: [
            ListTile(
              leading: Icon(Icons.person_4_sharp),
              tileColor: Colors.amber,
              title: Text("Podcasts"),
              subtitle: Text("Welcome to our hot podcast of flutter"),
            ),
            ListTile(
              tileColor: Colors.blue,
              title: Text("College"),
              subtitle: Text("Welcome to our recetly college iformations"),
            ),
            ListTile(
              tileColor: Colors.amber,
              title: Text("Church"),
              subtitle: Text("Welcome to Catholic church updates"),
            ),
            ListTile(
              tileColor: Colors.blue,
              title: Text("Street"),
              subtitle: Text("Welcome Mkalama street upcomig news"),
            ),
            ListTile(
              tileColor: Colors.amber,
              title: Text("Home"),
              subtitle: Text("Welcome family related stuffs"),
            ),
            ListTile(
              tileColor: Colors.blue,
              title: Text("Books"),
              subtitle: Text("Welcome a catalogue of books of flutter"),
            ),
            ListTile(
              tileColor: Colors.amber,
              title: Text("Home"),
              subtitle: Text("Welcome family related stuffs"),
            ),
            ListTile(
              tileColor: Colors.blue,
              title: Text("Books"),
              subtitle: Text("Welcome a catalogue of books of flutter"),
            ),
            ListTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blue,
              ),
              tileColor: Colors.amber,
              title: Text("Home"),
              subtitle: Text("Welcome family related stuffs"),
            ),
            ListTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage("https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg?w=1200&h=992&q=70&fm=webp"),
              ),
              tileColor: Colors.blue,
              title: Text("Bayo"),
              subtitle: Text("Welcome a catalogue of books of flutter"),
            ),
          ],
        ),
      ),
    );
  }
}
