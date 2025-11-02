import 'dart:convert';

class TranslationModel {
  final Map<String, String> data;

  TranslationModel.fromJson(Map<String, dynamic> json)
    : data = json.map((key, value) => MapEntry(key, value.toString()));

  factory TranslationModel.fromJsonString(String jsonString) {
    final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
    return TranslationModel.fromJson(jsonMap);
  }

  String get(String key) => data[key] ?? '[MISSING:$key]';

  Map<String, dynamic> toJson() => data;
}
