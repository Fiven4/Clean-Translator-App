import '../../domain/entity/translation.dart';

class TranslationModel extends Translation {
  TranslationModel({required String translatedText})
      : super(translatedText: translatedText);

  factory TranslationModel.fromJson(Map<String, dynamic> json) {
    return TranslationModel(translatedText: json['responseData']['translatedText']);
  }
}

