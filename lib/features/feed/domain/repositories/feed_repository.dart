import 'package:dartz/dartz.dart';
import 'package:test_app/core/error/failure.dart';
import 'package:test_app/features/feed/domain/entities/api_post_entity.dart';
import 'package:test_app/features/feed/domain/entities/api_user_entity.dart';

abstract class FeedRepository {
  Future<Either<Failure, List<ApiPostEntity>>> getPosts();
  Future<Either<Failure, List<ApiUserEntity>>> getUsers();
}
