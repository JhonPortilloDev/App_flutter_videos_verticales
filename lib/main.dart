
import 'package:flutter_application_toktik/config/theme/app_theme.dart';
import 'package:flutter_application_toktik/infrastructure/datasources/local_video_datasource_impl.dart';
import 'package:flutter_application_toktik/infrastructure/repositories/video_post_repository_impl.dart';
import 'package:flutter_application_toktik/presentation/providers/discover_provider.dart';
import 'package:flutter_application_toktik/presentation/screens/discover/discover_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final videoPostRepository = VideoPostRepositoryImpl(
      videoPostDatasource: LocalVideoDatasorceImp(),
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              DiscoverProvider(videoPostRepository: videoPostRepository)
                ..loadNextPage(),
        ),
      ],
      child: MaterialApp(
        title: 'Toktik',
        debugShowCheckedModeBanner: false,
        theme: AppTheme().getTheme(),
        home: DiscoverScreen()
      ),
    );
  }
}