import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class LocalLoader {
  const LocalLoader();

  /// JSON faylni o‘qib, avtomatik decode qilib beradi.
  /// T — qaytadigan ma'lumot turi (Map, List, dynamic).
  Future<T> loadJsonAs<T>(String path) async {
    final jsonString = await rootBundle.loadString(path);
    final decoded = json.decode(jsonString);
    return decoded as T;
  }
}
