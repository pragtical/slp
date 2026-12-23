import 'dart:html';

/// Use `RtcPeerConnection` from `dart:html` as a class type.
class RtcPeerConnection extends EventTarget {

  /// Declared by `dart:html`. Use `RtcPeerConnection(Map rtcIceServers, [ Map? mediaConstraints ]);` on `RtcPeerConnection`.
  RtcPeerConnection(Map rtcIceServers, [ Map? mediaConstraints ]);

  /// Declared by `dart:html`. Use `Future addIceCandidate(Object candidate, [ VoidCallback? successCallback, RtcPeerConnectionErrorCallback? failureCallback ]);` on `RtcPeerConnection`.
  Future addIceCandidate(Object candidate, [ VoidCallback? successCallback, RtcPeerConnectionErrorCallback? failureCallback ]);

  /// Declared by `dart:html`. Use `void addStream(MediaStream? stream, [ Map? mediaConstraints ]);` on `RtcPeerConnection`.
  void addStream(MediaStream? stream, [ Map? mediaConstraints ]);

  /// Static factory designed to expose `addstream` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MediaStreamEvent> addStreamEvent;

  /// Declared by `dart:html`. Use `RtcRtpSender addTrack(MediaStreamTrack track, MediaStream streams);` on `RtcPeerConnection`.
  RtcRtpSender addTrack(MediaStreamTrack track, MediaStream streams);

  /// Declared by `dart:html`. Use `void close();` on `RtcPeerConnection`.
  void close();

  /// Declared by `dart:html`. Use `String? connectionState;` on `RtcPeerConnection`.
  String? connectionState;

  /// Static factory designed to expose `connectionstatechange` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> connectionStateChangeEvent;

  /// Declared by `dart:html`. Use `Future<RtcSessionDescription> createAnswer([ Map? options ]);` on `RtcPeerConnection`.
  Future<RtcSessionDescription> createAnswer([ Map? options ]);

  /// Declared by `dart:html`. Use `RtcDataChannel createDataChannel(String label, [ Map? dataChannelDict ]);` on `RtcPeerConnection`.
  RtcDataChannel createDataChannel(String label, [ Map? dataChannelDict ]);

  /// Declared by `dart:html`. Use `RtcDtmfSender createDtmfSender(MediaStreamTrack track);` on `RtcPeerConnection`.
  RtcDtmfSender createDtmfSender(MediaStreamTrack track);

  /// Declared by `dart:html`. Use `Future<RtcSessionDescription> createOffer([ Map? options ]);` on `RtcPeerConnection`.
  Future<RtcSessionDescription> createOffer([ Map? options ]);

  /// Static factory designed to expose `datachannel` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<RtcDataChannelEvent> dataChannelEvent;

  /// Declared by `dart:html`. Use `static Future generateCertificate(dynamic keygenAlgorithm);` on `RtcPeerConnection`.
  static Future generateCertificate(dynamic keygenAlgorithm);

  /// Temporarily exposes _getStats and old getStats as getLegacyStats until Chrome fully supports new getStats API.
  Future<RtcStatsResponse> getLegacyStats([ MediaStreamTrack? selector ]);

  /// Declared by `dart:html`. Use `List<MediaStream> getLocalStreams();` on `RtcPeerConnection`.
  List<MediaStream> getLocalStreams();

  /// Declared by `dart:html`. Use `List<RtcRtpReceiver> getReceivers();` on `RtcPeerConnection`.
  List<RtcRtpReceiver> getReceivers();

  /// Declared by `dart:html`. Use `List<MediaStream> getRemoteStreams();` on `RtcPeerConnection`.
  List<MediaStream> getRemoteStreams();

  /// Declared by `dart:html`. Use `List<RtcRtpSender> getSenders();` on `RtcPeerConnection`.
  List<RtcRtpSender> getSenders();

  /// Declared by `dart:html`. Use `Future<RtcStatsReport> getStats();` on `RtcPeerConnection`.
  Future<RtcStatsReport> getStats();

  /// Static factory designed to expose `icecandidate` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<RtcPeerConnectionIceEvent> iceCandidateEvent;

  /// Declared by `dart:html`. Use `String? iceConnectionState;` on `RtcPeerConnection`.
  String? iceConnectionState;

  /// Static factory designed to expose `iceconnectionstatechange` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> iceConnectionStateChangeEvent;

  /// Declared by `dart:html`. Use `String? iceGatheringState;` on `RtcPeerConnection`.
  String? iceGatheringState;

  /// Declared by `dart:html`. Use `RtcSessionDescription? localDescription;` on `RtcPeerConnection`.
  RtcSessionDescription? localDescription;

  /// Static factory designed to expose `negotiationneeded` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> negotiationNeededEvent;

  /// Stream of `addstream` events handled by this RtcPeerConnection.
  Stream<MediaStreamEvent> onAddStream;

  /// Stream of `connectionstatechange` events handled by this RtcPeerConnection.
  Stream<Event> onConnectionStateChange;

  /// Stream of `datachannel` events handled by this RtcPeerConnection.
  Stream<RtcDataChannelEvent> onDataChannel;

  /// Stream of `icecandidate` events handled by this RtcPeerConnection.
  Stream<RtcPeerConnectionIceEvent> onIceCandidate;

  /// Stream of `iceconnectionstatechange` events handled by this RtcPeerConnection.
  Stream<Event> onIceConnectionStateChange;

  /// Stream of `negotiationneeded` events handled by this RtcPeerConnection.
  Stream<Event> onNegotiationNeeded;

  /// Stream of `removestream` events handled by this RtcPeerConnection.
  Stream<MediaStreamEvent> onRemoveStream;

  /// Stream of `signalingstatechange` events handled by this RtcPeerConnection.
  Stream<Event> onSignalingStateChange;

  /// Stream of `track` events handled by this RtcPeerConnection.
  Stream<RtcTrackEvent> onTrack;

  /// Declared by `dart:html`. Use `RtcSessionDescription? remoteDescription;` on `RtcPeerConnection`.
  RtcSessionDescription? remoteDescription;

  /// Declared by `dart:html`. Use `void removeStream(MediaStream? stream);` on `RtcPeerConnection`.
  void removeStream(MediaStream? stream);

  /// Static factory designed to expose `removestream` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MediaStreamEvent> removeStreamEvent;

  /// Declared by `dart:html`. Use `void removeTrack(RtcRtpSender sender);` on `RtcPeerConnection`.
  void removeTrack(RtcRtpSender sender);

  /// Declared by `dart:html`. Use `void setConfiguration(Map configuration);` on `RtcPeerConnection`.
  void setConfiguration(Map configuration);

  /// Declared by `dart:html`. Use `Future setLocalDescription(Map description);` on `RtcPeerConnection`.
  Future setLocalDescription(Map description);

  /// Declared by `dart:html`. Use `Future setRemoteDescription(Map description);` on `RtcPeerConnection`.
  Future setRemoteDescription(Map description);

  /// Declared by `dart:html`. Use `String? signalingState;` on `RtcPeerConnection`.
  String? signalingState;

  /// Static factory designed to expose `signalingstatechange` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> signalingStateChangeEvent;

  /// Checks if Real Time Communication (RTC) APIs are supported and enabled on the current platform.
  bool supported;

  /// Static factory designed to expose `track` events to event handlers that are not necessarily instances of RtcPeerConnection.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<RtcTrackEvent> trackEvent;

}
