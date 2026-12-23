/**
 * Remote playback event map interface. Pass to `RemotePlayback.addEventListener()` and `RemotePlayback.removeEventListener()`.
 */
declare class RemotePlaybackEventMap {

  /**
   * The `connect` event supplies a `Event` to a listener registered for this name.
   */
  connect: Event;

  /**
   * The `connecting` event supplies a `Event` to a listener registered for this name.
   */
  connecting: Event;

  /**
   * The `disconnect` event supplies a `Event` to a listener registered for this name.
   */
  disconnect: Event;
}
