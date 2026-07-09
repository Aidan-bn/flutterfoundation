import 'package:flutter/material.dart';

class SecodDay extends StatelessWidget {
  const SecodDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10),
        Center(
          child: Container(
            color: Colors.blue,
            // height: double.infinity,
            // height: 150,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 10,
                children: List.generate(20, (index) => const Icon(Icons.account_balance, size: 30,)
                ),
              ),
              
            ),
          ),
        ),
        SizedBox(height: 10),
        Container(
            color: Colors.blue,
          child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(10, (index) => const Flexible(
                fit: FlexFit.loose,
                child: Icon(Icons.ac_unit, size: 30),
                ),
              ),
            ),
        ),
        Row(
          children: List.generate(5, (index) => Expanded(
            child: Padding(padding: EdgeInsets.all(10),
            child: Container(
              color: Colors.blue,
              height: 60,
              width: 100,
            ),
            ),
          )
        ),
        ),
      ],
    );
  }
}