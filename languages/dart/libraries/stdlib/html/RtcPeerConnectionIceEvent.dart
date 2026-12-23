import 'dart:html';

/// Use `RtcPeerConnectionIceEvent` from `dart:html` as a class type.
class RtcPeerConnectionIceEvent extends Event {

  /// Declared by `dart:html`. Use `RtcPeerConnectionIceEvent(String type, [ Map? eventInitDict ]);` on `RtcPeerConnectionIceEvent`.
  RtcPeerConnectionIceEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `RtcIceCandidate? candidate;` on `RtcPeerConnectionIceEvent`.
  RtcIceCandidate? candidate;

}
