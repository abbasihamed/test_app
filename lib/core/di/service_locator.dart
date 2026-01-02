import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:test_app/core/network/dio_client.dart';
import 'package:test_app/features/feed/data/api_source/feed_api_source.dart';
import 'package:test_app/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:test_app/features/feed/domain/repositories/feed_repository.dart';

final sl = GetIt.instance;

void initLocator() {
  if (!sl.isRegistered<Dio>()) {
    sl.registerLazySingleton<Dio>(() => DioClient().dio);
  }
  if (!sl.isRegistered<FeedApiSource>()) {
    sl.registerLazySingleton<FeedApiSource>(() => FeedApiSourceImpl(dio: sl<Dio>()));
  }
  if (!sl.isRegistered<FeedRepository>()) {
    sl.registerLazySingleton<FeedRepository>(
      () => FeedRepositoryImpl(apiSource: sl<FeedApiSource>()),
    );
  }
}

