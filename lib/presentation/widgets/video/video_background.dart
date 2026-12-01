import 'package:material_ui/material_ui.dart';

class VideoBackground extends StatelessWidget {
  final List<Color> colors;

  const VideoBackground({
    super.key,
    this.colors = const [Colors.transparent, Colors.black87],
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: colors,
            ),
          ),
        ),
      ),
    );
  }
}
