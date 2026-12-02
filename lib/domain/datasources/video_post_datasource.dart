

import 'package:flutter_application_toktik/domain/entities/video_post.dart';

abstract class VideoPostDatasource {
  // Obtiene los videos de tendencia por página 
  //pero sin implementar la lógica de paginación, solo devuelve una lista de videos
  Future<List<VideoPost>> getTrendingVideosByPage(int page);
  Future<List<VideoPost>> getFavoriteVideosByUser(String userId);
}