import 'package:flutter/material.dart';

class ThirdDay extends StatelessWidget {
  const ThirdDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.amber,
        width: 600,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(50, 20, 50, 0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text("Kindly fill in your credential and Proceed", 
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight(700)),
                    textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Text("User name"),
              TextField(
                obscureText: true,
              ),
              SizedBox(height: 10),
              Text("User Email"),
              TextField( ),
              SizedBox(height: 10),
              SizedBox(height: 10),
              Text("Password"),
              TextField(
                obscureText: true,
              ),
              SizedBox(height: 10),
              Center(
                child: ElevatedButton(
                  onPressed: (){}, 
                  child: Text("Submit")),
              )
            ]
          ),
        ),
      ),
    );
  }
}