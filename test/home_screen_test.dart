import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampd_assignment/models/get_videos_response_model.dart';
import 'package:kampd_assignment/repository/video_repository.dart';
import 'package:kampd_assignment/views/home_screen.dart';

class FakeVideoRepository extends VideoRepository {
  FakeVideoRepository({this.fail = false});

  bool fail;

  @override
  Future<List<Video>> getVideos() async {
    if (fail) throw Exception('failed');
    return [];
  }
}

void main() {
  testWidgets('shows the video feed when videos load', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(videoRepository: FakeVideoRepository())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Scroll for videos'), findsOneWidget);
    expect(find.byType(PageView), findsOneWidget);
  });

  testWidgets('retries loading after an error', (tester) async {
    final repository = FakeVideoRepository(fail: true);
    await tester.pumpWidget(
      MaterialApp(home: HomeScreen(videoRepository: repository)),
    );
    await tester.pumpAndSettle();

    final error = find.text('Oops! Failed to load video. Tap to retry.');
    expect(error, findsOneWidget);

    repository.fail = false;
    await tester.tap(error);
    await tester.pumpAndSettle();

    expect(find.byType(PageView), findsOneWidget);
  });
}
