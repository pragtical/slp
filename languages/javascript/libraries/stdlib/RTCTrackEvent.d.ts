/**
 * The WebRTC API interface **`RTCTrackEvent`** represents the track event, which is sent when a new MediaStreamTrack is added to an RTCRtpReceiver which is part of the RTCPeerConnection.
 */
declare class RTCTrackEvent extends Event {

  /**
   * The read-only **`receiver`** property of the RTCTrackEvent interface indicates the RTCRtpReceiver which is used to receive data containing media for the track to which the event refers.
   */
  receiver: RTCRtpReceiver;

  /**
   * The WebRTC API interface RTCTrackEvent's read-only **`streams`** property specifies an array of MediaStream objects, one for each of the streams that comprise the track being added to the RTCPeerConnection.
   */
  streams: ReadonlyArray<MediaStream>;

  /**
   * The WebRTC API interface RTCTrackEvent's read-only **`track`** property specifies the MediaStreamTrack that has been added to the RTCPeerConnection.
   */
  track: MediaStreamTrack;

  /**
   * The WebRTC API interface RTCTrackEvent's read-only **`transceiver`** property indicates the RTCRtpTransceiver affiliated with the event's track.
   */
  transceiver: RTCRtpTransceiver;

  /**
   * Prototype shared by instances of `RTCTrackEvent`. Use it to inspect the instance API.
   */
  static prototype: RTCTrackEvent;

  /**
   * Construct an instance with `new RTCTrackEvent(type, eventInitDict)`.
   *
   * The WebRTC API interface **`RTCTrackEvent`** represents the track event, which is sent when a new MediaStreamTrack is added to an RTCRtpReceiver which is part of the RTCPeerConnection.
   */
  constructor(type: string, eventInitDict: RTCTrackEventInit);
}
