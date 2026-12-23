import 'dart:html';

/// Use `RtcDataChannelEvent` from `dart:html` as a class type.
class RtcDataChannelEvent extends Event {

  /// Declared by `dart:html`. Use `RtcDataChannelEvent(String type, Map eventInitDict);` on `RtcDataChannelEvent`.
  RtcDataChannelEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `RtcDataChannel? channel;` on `RtcDataChannelEvent`.
  RtcDataChannel? channel;

}
