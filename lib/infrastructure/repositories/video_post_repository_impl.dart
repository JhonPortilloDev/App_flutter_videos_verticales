import 'package:flutter_application_toktik/domain/datasources/video_post_datasource.dart';
import 'package:flutter_application_toktik/domain/entities/video_post.dart';
import 'package:flutter_application_toktik/domain/repositories/video_post_repository.dart';

class VideoPostRepositoryImpl implements VideoPostRepository {

  final VideoPostDatasource videoPostDatasource;

  new({required this.videoPostDatasource});

  @override
  Future<List<VideoPost>> getFavoriteVideosByUser(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getTrendingVideosByPage(int page) {
    return videoPostDatasource.getTrendingVideosByPage(page);
  }

}
