import 'package:dio/dio.dart';
import 'package:test_app/core/network/dio_client.dart';

abstract class FeedApiSource {
  Future<List<Map<String, dynamic>>> getPosts();
  Future<List<Map<String, dynamic>>> getUsers();
}

class FeedApiSourceImpl implements FeedApiSource {
  FeedApiSourceImpl({Dio? dio}) : _dio = dio ?? DioClient().dio;

  final Dio _dio;

  @override
  Future<List<Map<String, dynamic>>> getPosts() async {
    final response = await _dio.get('/posts');
    final data = response.data as List<dynamic>;
    return data.cast<Map<String, dynamic>>();
  }

  @override
  Future<List<Map<String, dynamic>>> getUsers() async {
    final response = await _dio.get('/users');
    final data = response.data as List<dynamic>;
    return data.cast<Map<String, dynamic>>();
  }
}
