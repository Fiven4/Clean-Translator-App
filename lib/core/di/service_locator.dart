import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../feature/translation/data/datasource/translation_remote_data_source.dart';
import '../../feature/translation/data/repository/translation_repository_impl.dart';
import '../../feature/translation/domain/repository/translation_repository.dart';
import '../../feature/translation/domain/usecase/translate_text.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => ApiClient());

  sl.registerLazySingleton<TranslationRemoteDataSource>(
          () => TranslationRemoteDataSourceImpl(sl()));

  sl.registerLazySingleton<TranslationRepository>(
          () => TranslationRepositoryImpl(sl()));

  sl.registerLazySingleton(() => TranslateText(sl()));
}