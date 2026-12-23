/**
 * Rtc peer connection event map interface. Pass to `RTCPeerConnection.addEventListener()` and `RTCPeerConnection.removeEventListener()`.
 */
declare class RTCPeerConnectionEventMap {

  /**
   * The `connectionstatechange` event supplies a `Event` to a listener registered for this name.
   */
  connectionstatechange: Event;

  /**
   * The `datachannel` event supplies a `RTCDataChannelEvent` to a listener registered for this name.
   */
  datachannel: RTCDataChannelEvent;

  /**
   * The `icecandidate` event supplies a `RTCPeerConnectionIceEvent` to a listener registered for this name.
   */
  icecandidate: RTCPeerConnectionIceEvent;

  /**
   * The `icecandidateerror` event supplies a `RTCPeerConnectionIceErrorEvent` to a listener registered for this name.
   */
  icecandidateerror: RTCPeerConnectionIceErrorEvent;

  /**
   * The `iceconnectionstatechange` event supplies a `Event` to a listener registered for this name.
   */
  iceconnectionstatechange: Event;

  /**
   * The `icegatheringstatechange` event supplies a `Event` to a listener registered for this name.
   */
  icegatheringstatechange: Event;

  /**
   * The `negotiationneeded` event supplies a `Event` to a listener registered for this name.
   */
  negotiationneeded: Event;

  /**
   * The `signalingstatechange` event supplies a `Event` to a listener registered for this name.
   */
  signalingstatechange: Event;

  /**
   * The `track` event supplies a `RTCTrackEvent` to a listener registered for this name.
   */
  track: RTCTrackEvent;
}
