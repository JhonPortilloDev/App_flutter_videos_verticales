import 'package:flutter/widgets.dart';
import 'package:flutter_application_toktik/domain/entities/video_post.dart';
import 'package:flutter_application_toktik/presentation/widgets/shared/video_buttons.dart';
import 'package:flutter_application_toktik/presentation/widgets/video/fullscreen_player.dart';
import 'package:flutter_application_toktik/presentation/widgets/video/video_background.dart';
import 'package:material_ui/material_ui.dart';

class VideoScrollableView extends StatelessWidget {
  final List<VideoPost> videos;

  const new({super.key, required this.videos});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      itemCount: videos.length,
      itemBuilder: (context, index) {
        final VideoPost videoPost = videos[index];
        return Stack(
          children:[
            //Video --**--
            SizedBox.expand(
              child: FullscreenPlayer(
                videoUrl: videoPost.videoUrl,
                caption: videoPost.caption,
              ),
            ),
            
            //Boton de video --**--
            Positioned(
              bottom: 20,
              right: 20,
              child: VideoButtons(video: videoPost),
            ),

            //Fondo del video --**--
            VideoBackground(),
          ]
        );
      },
    );
  }
}
