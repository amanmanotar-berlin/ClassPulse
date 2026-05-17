import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

List<Map<String, dynamic>> subjects = [];

Future<void> saveSubjects() async {

  final prefs =
      await SharedPreferences.getInstance();

  String encodedData =
      jsonEncode(subjects);

  await prefs.setString(
    'subjects',
    encodedData,
  );
}

Future<void> loadSubjects() async {

  final prefs =
      await SharedPreferences.getInstance();

  String? data =
      prefs.getString('subjects');

  if (data != null) {

    List decodedData =
        jsonDecode(data);

    subjects =
        List<Map<String, dynamic>>.from(
          decodedData,
        );
  }
}