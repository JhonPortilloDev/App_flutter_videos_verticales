import 'package:flutter_application_toktik/domain/entities/video_post.dart';
import 'package:flutter_application_toktik/infrastructure/models/local_video_model.dart';
import 'package:flutter_application_toktik/shared/data/local_video_post.dart';
import 'package:material_ui/material_ui.dart';

//Proveedor de estado para la pantalla de Discover
class DiscoverProvider extends ChangeNotifier {
  //TODO: Repository DataSource --

  // initial loading state -- Se usa para mostrar un indicador de carga mientras se obtienen los videos
  bool initialLoading = true;
  List<VideoPost> videos = [];

  // Funcion para obtener los videos
  Future<void> loadNextPage() async {
    await Future.delayed(const Duration(seconds: 2));
    // Lista de Videos
    // Mapear los datos de videoPosts a la entidad VideoPost
    final List<VideoPost> newVideos = videoPosts
        .map((video) => LocalVideoModel.fromJson(video).toVideoPostEntity())
        .toList();

    // Agregar los nuevos videos a la lista existente
    videos.addAll(newVideos);
    initialLoading = false;
    notifyListeners();
  }
}
