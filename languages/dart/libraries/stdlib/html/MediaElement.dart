import 'dart:html';

/// Use `MediaElement` from `dart:html` as a class type.
class MediaElement extends HtmlElement {

  /// Declared by `dart:html`. Use `static const int HAVE_CURRENT_DATA;` on `MediaElement`.
  static const int HAVE_CURRENT_DATA;

  /// Declared by `dart:html`. Use `static const int HAVE_ENOUGH_DATA;` on `MediaElement`.
  static const int HAVE_ENOUGH_DATA;

  /// Declared by `dart:html`. Use `static const int HAVE_FUTURE_DATA;` on `MediaElement`.
  static const int HAVE_FUTURE_DATA;

  /// Declared by `dart:html`. Use `static const int HAVE_METADATA;` on `MediaElement`.
  static const int HAVE_METADATA;

  /// Declared by `dart:html`. Use `static const int HAVE_NOTHING;` on `MediaElement`.
  static const int HAVE_NOTHING;

  /// Declared by `dart:html`. Use `static const int NETWORK_EMPTY;` on `MediaElement`.
  static const int NETWORK_EMPTY;

  /// Declared by `dart:html`. Use `static const int NETWORK_IDLE;` on `MediaElement`.
  static const int NETWORK_IDLE;

  /// Declared by `dart:html`. Use `static const int NETWORK_LOADING;` on `MediaElement`.
  static const int NETWORK_LOADING;

  /// Declared by `dart:html`. Use `static const int NETWORK_NO_SOURCE;` on `MediaElement`.
  static const int NETWORK_NO_SOURCE;

  /// Declared by `dart:html`. Use `TextTrack addTextTrack(String kind, [ String? label, String? language ]);` on `MediaElement`.
  TextTrack addTextTrack(String kind, [ String? label, String? language ]);

  /// Declared by `dart:html`. Use `int? audioDecodedByteCount;` on `MediaElement`.
  int? audioDecodedByteCount;

  /// Declared by `dart:html`. Use `AudioTrackList? audioTracks;` on `MediaElement`.
  AudioTrackList? audioTracks;

  /// Declared by `dart:html`. Use `bool autoplay;` on `MediaElement`.
  bool autoplay;

  /// Declared by `dart:html`. Use `TimeRanges buffered;` on `MediaElement`.
  TimeRanges buffered;

  /// Declared by `dart:html`. Use `String canPlayType(String? type, [ String? keySystem ]);` on `MediaElement`.
  String canPlayType(String? type, [ String? keySystem ]);

  /// Declared by `dart:html`. Use `MediaStream captureStream();` on `MediaElement`.
  MediaStream captureStream();

  /// Declared by `dart:html`. Use `bool controls;` on `MediaElement`.
  bool controls;

  /// Declared by `dart:html`. Use `DomTokenList? controlsList;` on `MediaElement`.
  DomTokenList? controlsList;

  /// Declared by `dart:html`. Use `String? crossOrigin;` on `MediaElement`.
  String? crossOrigin;

  /// Declared by `dart:html`. Use `String currentSrc;` on `MediaElement`.
  String currentSrc;

  /// Declared by `dart:html`. Use `num currentTime;` on `MediaElement`.
  num currentTime;

  /// Declared by `dart:html`. Use `bool? defaultMuted;` on `MediaElement`.
  bool? defaultMuted;

  /// Declared by `dart:html`. Use `num defaultPlaybackRate;` on `MediaElement`.
  num defaultPlaybackRate;

  /// Declared by `dart:html`. Use `bool disableRemotePlayback;` on `MediaElement`.
  bool disableRemotePlayback;

  /// Declared by `dart:html`. Use `num duration;` on `MediaElement`.
  num duration;

  /// Declared by `dart:html`. Use `bool ended;` on `MediaElement`.
  bool ended;

  /// Declared by `dart:html`. Use `MediaError? error;` on `MediaElement`.
  MediaError? error;

  /// Declared by `dart:html`. Use `void load();` on `MediaElement`.
  void load();

  /// Declared by `dart:html`. Use `bool loop;` on `MediaElement`.
  bool loop;

  /// Declared by `dart:html`. Use `MediaKeys? mediaKeys;` on `MediaElement`.
  MediaKeys? mediaKeys;

  /// Declared by `dart:html`. Use `bool muted;` on `MediaElement`.
  bool muted;

  /// Declared by `dart:html`. Use `int? networkState;` on `MediaElement`.
  int? networkState;

  /// Declared by `dart:html`. Use `void pause();` on `MediaElement`.
  void pause();

  /// Declared by `dart:html`. Use `bool paused;` on `MediaElement`.
  bool paused;

  /// Declared by `dart:html`. Use `Future play();` on `MediaElement`.
  Future play();

  /// Declared by `dart:html`. Use `num playbackRate;` on `MediaElement`.
  num playbackRate;

  /// Declared by `dart:html`. Use `TimeRanges played;` on `MediaElement`.
  TimeRanges played;

  /// Declared by `dart:html`. Use `String preload;` on `MediaElement`.
  String preload;

  /// Declared by `dart:html`. Use `int readyState;` on `MediaElement`.
  int readyState;

  /// Declared by `dart:html`. Use `RemotePlayback? remote;` on `MediaElement`.
  RemotePlayback? remote;

  /// Declared by `dart:html`. Use `TimeRanges seekable;` on `MediaElement`.
  TimeRanges seekable;

  /// Declared by `dart:html`. Use `bool seeking;` on `MediaElement`.
  bool seeking;

  /// Declared by `dart:html`. Use `Future setMediaKeys(MediaKeys? mediaKeys);` on `MediaElement`.
  Future setMediaKeys(MediaKeys? mediaKeys);

  /// Declared by `dart:html`. Use `Future setSinkId(String sinkId);` on `MediaElement`.
  Future setSinkId(String sinkId);

  /// Declared by `dart:html`. Use `String? sinkId;` on `MediaElement`.
  String? sinkId;

  /// Declared by `dart:html`. Use `String src;` on `MediaElement`.
  String src;

  /// Declared by `dart:html`. Use `MediaStream? srcObject;` on `MediaElement`.
  MediaStream? srcObject;

  /// Declared by `dart:html`. Use `TextTrackList? textTracks;` on `MediaElement`.
  TextTrackList? textTracks;

  /// Declared by `dart:html`. Use `int? videoDecodedByteCount;` on `MediaElement`.
  int? videoDecodedByteCount;

  /// Declared by `dart:html`. Use `VideoTrackList? videoTracks;` on `MediaElement`.
  VideoTrackList? videoTracks;

  /// Declared by `dart:html`. Use `num volume;` on `MediaElement`.
  num volume;

}
