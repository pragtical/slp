import 'dart:html';

/// Use `RtcDtmfSender` from `dart:html` as a class type.
class RtcDtmfSender extends EventTarget {

  /// Declared by `dart:html`. Use `bool? canInsertDtmf;` on `RtcDtmfSender`.
  bool? canInsertDtmf;

  /// Declared by `dart:html`. Use `int? duration;` on `RtcDtmfSender`.
  int? duration;

  /// Declared by `dart:html`. Use `void insertDtmf(String tones, [ int? duration, int? interToneGap ]);` on `RtcDtmfSender`.
  void insertDtmf(String tones, [ int? duration, int? interToneGap ]);

  /// Declared by `dart:html`. Use `int? interToneGap;` on `RtcDtmfSender`.
  int? interToneGap;

  /// Stream of `tonechange` events handled by this RtcDtmfSender.
  Stream<RtcDtmfToneChangeEvent> onToneChange;

  /// Declared by `dart:html`. Use `String? toneBuffer;` on `RtcDtmfSender`.
  String? toneBuffer;

  /// Static factory designed to expose `tonechange` events to event handlers that are not necessarily instances of RtcDtmfSender.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<RtcDtmfToneChangeEvent> toneChangeEvent;

  /// Declared by `dart:html`. Use `MediaStreamTrack? track;` on `RtcDtmfSender`.
  MediaStreamTrack? track;

}
