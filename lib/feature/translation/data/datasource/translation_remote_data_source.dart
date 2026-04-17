import '../../../../core/network/api_client.dart';
import '../model/translation_model.dart';

abstract class TranslationRemoteDataSource {
  Future<TranslationModel> translate(String text, String sourceLang, String targetLang);
}

class TranslationRemoteDataSourceImpl implements TranslationRemoteDataSource {
  final ApiClient apiClient;

  TranslationRemoteDataSourceImpl(this.apiClient);

  @override
  Future<TranslationModel> translate(String text, String sourceLang, String targetLang) async {
    final response = await apiClient.dio.get(
      'https://api.mymemory.translated.net/get',
      queryParameters: {
        'q': text,
        'langpair': '$sourceLang|$targetLang',
      },
    );
    return TranslationModel.fromJson(response.data);
  }
}

