import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toktik/config/theme/app_theme.dart';
import 'package:toktik/infrastructure/repositories/video_posts_repository_impl.dart';
import 'package:toktik/infrastructure/sources/local_video_datasource_impl.dart';
import 'package:toktik/presentation/screens/discover/discover_screen.dart';
import 'package:toktik/providers/discover_provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final  videoPostRepository = VideoPostsRepositoryImpl(
      videoPostDatasource: LocalVideoDatasourceImpl()
    );

    return MultiProvider(
        
        providers: [
          ChangeNotifierProvider(
            lazy: false,
            create: (_) => DiscoverProvider(videoPostRepository: videoPostRepository)..loadNextPage())
        ],
      child: MaterialApp(
        title: 'TokTik',
        debugShowCheckedModeBanner: false,
        theme: AppTheme().getTheme(),
        home:const DiscoverScreen(),
      ),
    );
  }
}