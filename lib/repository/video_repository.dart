import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:kampd_assignment/constants/app_strings.dart';
import 'package:kampd_assignment/models/get_videos_response_model.dart';

class VideoRepository {
  VideoRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  Future<List<Video>> getVideos() async {
    final body = await _bundle.loadString(AppStrings.videosAsset);
    final decodedJson = json.decode(body) as Map<String, dynamic>;
    final data = decodedJson['data'] as List<dynamic>;
    return data
        .map((video) => Video.fromJson(video as Map<String, dynamic>))
        .toList();
  }
}
