# kampd_assignment

A Flutter app that fetches a list of videos from an API and plays them in a scrollable feed. State is managed with BLoC.

## Structure

- `lib/repository/` fetches and parses the video list over HTTP
- `lib/bloc/` holds the events, states, and bloc for loading, loaded, and error states
- `lib/models/` defines the video response model
- `lib/views/` contains the home screen and the video player widget

## Packages

`flutter_bloc`, `http`, and `cached_video_player`

## Run

```bash
flutter pub get
flutter run
```

The API address is set in `lib/constants/app_strings.dart`.

## Demo

[Recording on Google Drive](https://drive.google.com/file/d/1FRLLjUOJGMXbJBc3eHE8WunHNk62mnVw/view?usp=share_link)
