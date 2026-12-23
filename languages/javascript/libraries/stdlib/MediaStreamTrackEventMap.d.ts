/**
 * Media stream track event map interface. Pass to `CanvasCaptureMediaStreamTrack.addEventListener()` and `CanvasCaptureMediaStreamTrack.removeEventListener()`.
 */
declare class MediaStreamTrackEventMap {

  /**
   * The `ended` event supplies a `Event` to a listener registered for this name.
   */
  ended: Event;

  /**
   * The `mute` event supplies a `Event` to a listener registered for this name.
   */
  mute: Event;

  /**
   * The `unmute` event supplies a `Event` to a listener registered for this name.
   */
  unmute: Event;
}
