class LanguageModel {
  const LanguageModel({required this.code, required this.localizations});

  factory LanguageModel.fromJson(Map<String, dynamic> json) => LanguageModel(
    code: json['culture'] as String,
    localizations:
        (json['localizations'] as Map?)?.cast<String, dynamic>() ?? {},
  );

  final String code;
  final Map<String, dynamic> localizations;
}
