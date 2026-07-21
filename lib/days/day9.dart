import 'package:flutter/material.dart';
import 'package:flutterfoundation/model/localservice.dart';
import 'package:flutterfoundation/model/quote.dart';

class NinethDay extends StatelessWidget {
  const NinethDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Quote>>(
        future: Localservice().loadQuote(),
        builder: (context, snapshot) {
          //List<Quote> quotes = snapshot.data!;

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          if (!snapshot.hasData) {
            return Center(child: Text("There is no Data"));
          }

          List<Quote> quotes = snapshot.data!;

          // if (snapshot.hasData) {
          return ListView.builder(
            itemCount: quotes.length,
            itemBuilder: (context, index) {
              return Card(
                shadowColor: Colors.blue,
                // shape: RoundedRectangleBorder(
                //   borderRadius: BorderRadius.circular(50),
                // ),
                elevation: 8,
                child: ListTile(
                  tileColor: Colors.amber,
                  leading: Icon(Icons.format_quote),
                  title: Text(quotes[index].from),
                  subtitle: Text(quotes[index].text),
                ),
              );
            },
          );
          // }
        },
      ),
    );
  }
}
