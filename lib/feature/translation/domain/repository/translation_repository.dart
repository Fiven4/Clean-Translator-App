import '../entity/translation.dart';

abstract class TranslationRepository {
  Future<Translation> translate(String text, String sourceLang, String targetLang);
}

