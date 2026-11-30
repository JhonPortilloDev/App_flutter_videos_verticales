import 'package:material_ui/material_ui.dart';

//Pantalla principal de videos
class DiscoverScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Discover')),
      body: const Center(child: Text('Discover Screen Content')),
    );
  }
}
