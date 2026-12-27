# kampd_assignment

A Flutter app that plays a list of videos in a vertically scrolling feed. State is managed with BLoC.

## Data

The video list is bundled sample data in `assets/videos.json`. Each entry points to a publicly hosted sample clip, so playback needs an internet connection.

## Structure

- `lib/repository/` loads and parses the bundled video list
- `lib/bloc/` holds the events, states, and bloc for loading, loaded, and error states
- `lib/models/` defines the video model
- `lib/views/` contains the home screen and the video player widget

## Packages

`flutter_bloc`, `video_player`, and `material_ui`

## Run

Requires Flutter 3.47 or later.

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter analyze
flutter test
```

## Demo

[Recording on Google Drive](https://drive.google.com/file/d/1FRLLjUOJGMXbJBc3eHE8WunHNk62mnVw/view?usp=share_link) of the original version.
