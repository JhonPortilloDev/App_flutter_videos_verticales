import 'package:flutter_application_toktik/domain/datasources/video_post_datasource.dart';
import 'package:flutter_application_toktik/domain/entities/video_post.dart';
import 'package:flutter_application_toktik/infrastructure/models/local_video_model.dart';
import 'package:flutter_application_toktik/shared/data/local_video_post.dart';

class LocalVideoDatasorceImp implements VideoPostDatasource {
  @override
  Future<List<VideoPost>> getFavoriteVideosByUser(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getTrendingVideosByPage(int page)  async {
    await Future.delayed(const Duration(seconds: 1));
    final List<VideoPost> newVideos = videoPosts
        .map((video) => LocalVideoModel.fromJson(video).toVideoPostEntity())
        .toList();
    return newVideos;
  }

}
