import '../entity/translation.dart';
import '../repository/translation_repository.dart';

class TranslateText {
  final TranslationRepository repository;

  TranslateText(this.repository);

  Future<Translation> call(String text, String sourceLang, String targetLang) async {
    return await repository.translate(text, sourceLang, targetLang);
  }
}

