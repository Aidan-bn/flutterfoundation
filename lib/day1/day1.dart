import 'package:flutter/material.dart';

class FlutterFoundatio extends StatelessWidget {
  const FlutterFoundatio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Welcome to flutter class", style: TextStyle(
            color: const Color(0xFF131212)
          ),),
          centerTitle: true,
          backgroundColor: Colors.lightBlue,
        ),
        body: Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                width: 280,
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Positioned(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundImage: NetworkImage("https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                      )
                      ),
                    Text("Madam Tum", style: TextStyle(fontWeight: FontWeight(800)),),
                    Divider(height: 10),
                    Text("Better Teacher"),
                    Divider(height: 10),
                    Text("46 Years"),
                    Divider(height: 10),
                    Text("I can teach you Kiswahili, Physics, Chemistry and Mathematics", style: TextStyle(
                      fontWeight: FontWeight(600),
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ), 
            ],
          )
          ),
      ),
    );
  }
}