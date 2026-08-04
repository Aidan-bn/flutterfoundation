import 'package:flutter/material.dart';
import 'package:flutterfoundation/days/day13.dart';
import 'package:provider/provider.dart';
// import 'package:flutterfoundation/days/day10.dart';
// import 'package:flutterfoundation/days/day11.dart';
// import 'package:flutterfoundation/days/day12.dart';
//import 'package:flutterfoundation/days/day1.dart';
//import 'package:flutterfoundation/days/day4.dart';
//import 'package:flutterfoundation/days/day5.dart';
//import 'package:flutterfoundation/days/day6.dart';
// import 'package:flutterfoundation/days/day7.dart';
// import 'package:flutterfoundation/days/day8.dart';
// import 'package:flutterfoundation/days/day9.dart';

// void main() {
//   runApp(const FlutterFoudation());
// }
void main() => runApp(
  ChangeNotifierProvider<UserDetailsProvider>(
    create: (_) => UserDetailsProvider(),
    child: FlutterFoudation(),
  ),
);

class FlutterFoudation extends StatelessWidget {
  const FlutterFoudation({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Welcome to flutter class",
            style: TextStyle(color: const Color(0xFF131212)),
          ),
          centerTitle: true,
          backgroundColor: Colors.lightBlue,
        ),
        // body: FirstDay(),
        //body: SecodDay(),
        //body: ThirdDay(),
        //body: FourthDay(),
        //body: FifthDay(),
        //body: SixthDay(),
        //body: SeventhDay(),
        //body: EightDay(),
        //body: NinethDay(),
        //body: TenthDay(),
        //body: EleventhDay(),
        //body: TwelvethDay(),
        body: UserForm(),
      ),
    );
  }
}
