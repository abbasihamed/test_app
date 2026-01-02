import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:test_app/core/error/failure.dart';
import 'package:test_app/features/feed/domain/repositories/feed_repository.dart';
import 'package:test_app/features/feed/domain/entities/api_post_entity.dart';
import 'package:test_app/features/feed/domain/entities/api_user_entity.dart';
import 'package:test_app/features/feed/presentation/cubit/feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  FeedCubit(this._repo) : super(FeedInitial());

  final FeedRepository _repo;
  List<ApiUserEntity> users = [];

  Future<void> fetchPosts() async {
    emit(FeedLoading());
    try {
      final Either<Failure, List<ApiPostEntity>> result = await _repo
          .getPosts();
      result.fold(
        (failure) => emit(FeedError(failure.message)),
        (posts) => emit(FeedLoaded(posts)),
      );
    } catch (e) {
      emit(FeedError(e.toString()));
    }
  }

  Future<void> fetchUsers() async {
    try {
      final Either<Failure, List<ApiUserEntity>> result = await _repo
          .getUsers();
      result.fold((failure) {}, (data) {
        users = data;
        final current = state;
        if (current is FeedLoaded) {
          emit(FeedLoaded(current.posts));
        }
      });
    } catch (_) {}
  }
}
