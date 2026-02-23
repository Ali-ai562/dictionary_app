class DictionaryModel {
  final String word;
  final List<Phonetic> phonetics;
  final List<Meaning> meanings;
  final License? license;
  final List<String> sourceUrls;

  DictionaryModel({
    required this.word,
    required this.phonetics,
    required this.meanings,
    this.license,
    required this.sourceUrls,
  });

  factory DictionaryModel.fromJson(Map<String, dynamic> json) {
    return DictionaryModel(
      word: json['word'] ?? '',
      phonetics: (json['phonetics'] as List? ?? [])
          .map((e) => Phonetic.fromJson(e))
          .toList(),
      meanings: (json['meanings'] as List? ?? [])
          .map((e) => Meaning.fromJson(e))
          .toList(),
      license: json['license'] != null
          ? License.fromJson(json['license'])
          : null,
      sourceUrls: List<String>.from(json['sourceUrls'] ?? []),
    );
  }
}

class Phonetic {
  final String? text;
  final String? audio;

  Phonetic({this.text, this.audio});

  factory Phonetic.fromJson(Map<String, dynamic> json) {
    return Phonetic(text: json['text'], audio: json['audio']);
  }
}

class Meaning {
  final String partOfSpeech;
  final List<Definition> definitions;
  final List<String> synonyms;
  final List<String> antonyms;

  Meaning({
    required this.partOfSpeech,
    required this.definitions,
    required this.synonyms,
    required this.antonyms,
  });

  factory Meaning.fromJson(Map<String, dynamic> json) {
    return Meaning(
      partOfSpeech: json['partOfSpeech'] ?? '',
      definitions: (json['definitions'] as List? ?? [])
          .map((e) => Definition.fromJson(e))
          .toList(),
      synonyms: List<String>.from(json['synonyms'] ?? []),
      antonyms: List<String>.from(json['antonyms'] ?? []),
    );
  }
}

class Definition {
  final String definition;
  final String? example;
  final List<String> synonyms;
  final List<String> antonyms;

  Definition({
    required this.definition,
    this.example,
    required this.synonyms,
    required this.antonyms,
  });

  factory Definition.fromJson(Map<String, dynamic> json) {
    return Definition(
      definition: json['definition'] ?? '',
      example: json['example'],
      synonyms: List<String>.from(json['synonyms'] ?? []),
      antonyms: List<String>.from(json['antonyms'] ?? []),
    );
  }
}

class License {
  final String name;
  final String url;

  License({required this.name, required this.url});

  factory License.fromJson(Map<String, dynamic> json) {
    return License(name: json['name'] ?? '', url: json['url'] ?? '');
  }
}
