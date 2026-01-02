import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:test_app/core/error/failure.dart';
import 'package:test_app/features/feed/data/api_source/feed_api_source.dart';
import 'package:test_app/features/feed/data/models/post_model.dart';
import 'package:test_app/features/feed/data/models/user_model.dart';
import 'package:test_app/features/feed/domain/entities/api_post_entity.dart';
import 'package:test_app/features/feed/domain/entities/api_user_entity.dart';
import 'package:test_app/features/feed/domain/repositories/feed_repository.dart';

class FeedRepositoryImpl implements FeedRepository {
  final FeedApiSource apiSource;
  FeedRepositoryImpl({required this.apiSource});

  @override
  Future<Either<Failure, List<ApiPostEntity>>> getPosts() async {
    try {
      final raw = await apiSource.getPosts();
      final models = raw.map((e) => PostModel.fromJson(e)).toList();
      return Right(models);
    } on DioException catch (e) {
      return Left(NetworkFailure(e.message ?? 'Network error'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ApiUserEntity>>> getUsers() async {
    try {
      final raw = await apiSource.getUsers();
      final models = raw.map((e) => UserModel.fromJson(e)).toList();
      return Right(models);
    } on DioException catch (e) {
      return Left(NetworkFailure(e.message ?? 'Network error'));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
