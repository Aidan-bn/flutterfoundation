import 'package:flutter/material.dart';

class SeventhDay extends StatefulWidget {
  const SeventhDay({super.key});

  @override
  State<SeventhDay> createState() => _SeventhDayState();
}

class _SeventhDayState extends State<SeventhDay> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: GridView.builder(
        itemCount: 4,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: GridTile(
              child: Container(
                color: Colors.grey,
                child: Center(
                  child: Text("Item ${index + 1}")
                  ),
              )
            ),
          );
        },
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
      ),

    );
  }
}
