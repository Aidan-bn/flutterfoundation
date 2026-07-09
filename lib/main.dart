import 'package:flutter/material.dart';
//import 'package:flutterfoundation/days/day1.dart';
import 'package:flutterfoundation/days/day2.dart';
import 'package:flutterfoundation/days/day3.dart';


void main() {
  runApp(const FlutterFoudation());
}

class FlutterFoudation extends StatelessWidget {
  const FlutterFoudation({super.key});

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
        // body: FirstDay(),
        //body: SecodDay(),
        body: ThirdDay(),
      ),
    );
  }
}

