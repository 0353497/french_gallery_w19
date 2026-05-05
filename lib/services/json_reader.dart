import 'dart:convert';

import 'package:flutter/services.dart';

class JsonReader {
  static Future<List> readArtWorks() async {
    final json = await rootBundle.loadString(
      "assets/module_c_am/media-files/data/artworks.json",
    );
    final data = await jsonDecode(json);
    return data;
  }
}
