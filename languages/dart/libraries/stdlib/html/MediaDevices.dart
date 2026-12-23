import 'dart:html';

/// Use `MediaDevices` from `dart:html` as a class type.
class MediaDevices extends EventTarget {

  /// Declared by `dart:html`. Use `Future<List> enumerateDevices();` on `MediaDevices`.
  Future<List> enumerateDevices();

  /// Declared by `dart:html`. Use `Map getSupportedConstraints();` on `MediaDevices`.
  Map getSupportedConstraints();

  /// Declared by `dart:html`. Use `Future<MediaStream> getUserMedia([ Map? constraints ]);` on `MediaDevices`.
  Future<MediaStream> getUserMedia([ Map? constraints ]);

}
