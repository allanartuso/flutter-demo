// ignore_for_file: constant_identifier_names

enum DemoLanguage {
  EN,
  DE,
  IT,
  FR,
  PT,
  ES,
}

DemoLanguage demoLanguageFromJson(String json) {
  return DemoLanguage.values
      .firstWhere((element) => element.toString().split('.').last == json);
}
