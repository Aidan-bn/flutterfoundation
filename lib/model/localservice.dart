import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutterfoundation/model/person.dart';
import 'package:flutterfoundation/model/quote.dart';

class Localservice {
  Future<String> loadPersonAssets() async {
    return await rootBundle.loadString("assets/data/person.json");
  }

  Future<Person> loadPerson() async {
    String jsonString = await loadPersonAssets();
    final jsonResponse = json.decode(jsonString);
    return Person.fromJson(jsonResponse);
  }

  Future<String> loadQouteAssets() async {
    return await rootBundle.loadString("assets/data/quotes.json");
  }

  Future<List<Quote>> loadQuote() async {
    String jsonString = await loadQouteAssets();
    //final jsonResponse = json.decode(jsonString);
    final List<dynamic> jsonResponse = json.decode(jsonString);
    return jsonResponse.map((item) => Quote.fromJson(item)).toList();
  }
}
