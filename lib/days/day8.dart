import 'package:flutter/material.dart';
import 'package:flutterfoundation/model/localservice.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutterfoundation/model/person.dart';

class EightDay extends StatelessWidget {
  const EightDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Working with JSON file and External fonts",
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: Colors.blue,
                  fontStyle: FontStyle.normal,
                  fontWeight: FontWeight(600),
                ),
              ),
            ),
          ),
          Center(
            child: Text(
              "Try using these font",
              style: GoogleFonts.oleoScript(textStyle: TextStyle(fontSize: 25)),
            ),
          ),
          FutureBuilder(
            future: Localservice().loadPerson(),
            builder: (context, snapshot) {

              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              }

              if (snapshot.hasData) {
                Person person = snapshot.data as Person;
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Card(
                      elevation: 4,
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              backgroundImage: NetworkImage(person.image),
                              radius: 50,
                            ),
                            SizedBox(height: 10),
                            Text(person.name),
                            SizedBox(height: 5),
                            Text(
                              "Age: ${person.age}",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[800],
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              person.description,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return Center(child: CircularProgressIndicator());
              }
            },
          ),
        ],
      ),
    );
  }
}
