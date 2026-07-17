import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutterfoundation/model/person.dart';

class Localservice {
  Future<String> loadPersonAssets() async {
    return await rootBundle.loadString("assets/data/person.json");
  }

  Future<Person> loadPerson() async {
    String jsonString = await loadPersonAssets();
    final jsonResponse = json.decode(jsonString);
    return Person.fromJson(jsonResponse);
  }
}
