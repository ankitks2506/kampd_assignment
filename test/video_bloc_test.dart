import 'package:flutter_test/flutter_test.dart';
import 'package:kampd_assignment/bloc/video_bloc.dart';
import 'package:kampd_assignment/bloc/video_events.dart';
import 'package:kampd_assignment/bloc/video_states.dart';
import 'package:kampd_assignment/models/get_videos_response_model.dart';
import 'package:kampd_assignment/repository/video_repository.dart';

class FailingVideoRepository extends VideoRepository {
  @override
  Future<List<Video>> getVideos() async => throw Exception('failed');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('repository loads the bundled sample videos', () async {
    final videos = await VideoRepository().getVideos();

    expect(videos, isNotEmpty);
    for (final video in videos) {
      expect(video.caption, isNotEmpty);
      expect(Uri.parse(video.url!).scheme, 'https');
    }
  });

  test('bloc emits loading and then loaded videos', () async {
    final bloc = VideoBloc(videoRepository: VideoRepository());
    final states = expectLater(
      bloc.stream,
      emitsInOrder([
        isA<VideoLoadingState>(),
        isA<VideoLoadedState>().having((s) => s.videos, 'videos', isNotEmpty),
      ]),
    );

    bloc.add(FetchVideos());
    await states;
    await bloc.close();
  });

  test('bloc emits an error when loading fails', () async {
    final bloc = VideoBloc(videoRepository: FailingVideoRepository());
    final states = expectLater(
      bloc.stream,
      emitsInOrder([isA<VideoLoadingState>(), isA<VideoErrorState>()]),
    );

    bloc.add(FetchVideos());
    await states;
    await bloc.close();
  });
}
