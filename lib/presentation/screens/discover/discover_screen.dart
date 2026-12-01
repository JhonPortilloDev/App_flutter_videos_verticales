import 'package:flutter_application_toktik/presentation/providers/discover_provider.dart';
import 'package:flutter_application_toktik/presentation/widgets/shared/video_scrollable_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

//Pantalla principal de videos
class DiscoverScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    //Accedemos al provider para poder usarlo en la pantalla
    //watch nos permite escuchar los cambios en el provider y actualizar la pantalla cuando sea necesario
    final discoverProvider = context.watch<DiscoverProvider>();


    return Scaffold(
      //Si el provider esta cargando, mostramos un indicador de carga, si no, mostramos la lista de videos
      body: discoverProvider.initialLoading
          ? const Center(child: CircularProgressIndicator(strokeWidth: 5))
          : VideoScrollableView(videos: discoverProvider.videos)
    );
  }
}
