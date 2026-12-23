import 'dart:html';

/// Use `RemotePlayback` from `dart:html` as a class type.
class RemotePlayback extends EventTarget {

  /// Declared by `dart:html`. Use `Future cancelWatchAvailability([ int? id ]);` on `RemotePlayback`.
  Future cancelWatchAvailability([ int? id ]);

  /// Declared by `dart:html`. Use `Future prompt();` on `RemotePlayback`.
  Future prompt();

  /// Declared by `dart:html`. Use `String? state;` on `RemotePlayback`.
  String? state;

  /// Declared by `dart:html`. Use `Future<int> watchAvailability(RemotePlaybackAvailabilityCallback callback);` on `RemotePlayback`.
  Future<int> watchAvailability(RemotePlaybackAvailabilityCallback callback);

}
