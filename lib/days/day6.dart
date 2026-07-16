import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Scaffold(body: SixthDay())));
}

class SixthDay extends StatelessWidget {
  const SixthDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView(
        children: [
          _getPerson(0),
          _getPerson(1),
          _getPerson(2),
          SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
                  height: 300,
                  child: ListView.custom(
                    childrenDelegate: SliverChildBuilderDelegate((
                      BuildContext context,
                      int index,
                    ) {
                      return Card(
                        color: Colors.amber,
                        child: SizedBox(
                          height: 80,
                          width: 80,
                          child: Center(
                            child: Text("Card ${index + 1}")
                            )
                        ),
                      );
                    }, childCount: 4),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _getPerson(int index) {
  return Container(
    alignment: Alignment.center,
    height: 100,
    width: 40,
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    color: Colors.blue.shade100,
    child: Text("Item No ${index + 1}"),
  );
}
