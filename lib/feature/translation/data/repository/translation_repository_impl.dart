import '../../domain/entity/translation.dart';
import '../../domain/repository/translation_repository.dart';
import '../datasource/translation_remote_data_source.dart';

class TranslationRepositoryImpl implements TranslationRepository {
  final TranslationRemoteDataSource remoteDataSource;

  TranslationRepositoryImpl(this.remoteDataSource);

  @override
  Future<Translation> translate(String text, String sourceLang, String targetLang) async {
    return await remoteDataSource.translate(text, sourceLang, targetLang);
  }
}

