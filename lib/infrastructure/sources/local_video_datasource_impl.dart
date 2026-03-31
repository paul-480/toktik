import 'package:toktik/domain/entities/video_post.dart';
import 'package:toktik/domain/sources/video_post_datasource.dart';
import 'package:toktik/infrastructure/models/local_video_model.dart';
import 'package:toktik/shared/data/local_video_posts.dart';

class LocalVideoDatasourceImpl implements VideoPostDatasource {
  @override
  Future<List<VideoPost>> getFavoriteVideosByUser(String userID) {

    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getTrendingVideosByPage(int page) async {
    await Future.delayed(const Duration(seconds: 2));

      final List<VideoPost> newVideos = videoPosts.map(
        (video) => LocalVideoModel
        .fromJson(video)
        .toVideoPost()).toList();

      return newVideos;

  }
}