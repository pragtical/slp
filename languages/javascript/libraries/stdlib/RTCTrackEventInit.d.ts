/**
 * Pass an options object to `new RTCTrackEvent()`. Include `receiver`, `track` and `transceiver`.
 */
declare class RTCTrackEventInit extends EventInit {

  /**
   * The `RTCRtpReceiver` which is being used to receive the track's media.
   */
  receiver: RTCRtpReceiver;

  /**
   * An array of `MediaStream` objects representing each of the streams that comprise the event's corresponding track.
   */
  streams: MediaStream[];

  /**
   * The `MediaStreamTrack` the event is associated with.
   */
  track: MediaStreamTrack;

  /**
   * The `RTCRtpTransceiver` associated with the event.
   */
  transceiver: RTCRtpTransceiver;
}
