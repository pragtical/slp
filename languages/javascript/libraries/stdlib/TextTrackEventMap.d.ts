/**
 * Text track event map interface. Pass to `TextTrack.addEventListener()` and `TextTrack.removeEventListener()`.
 */
declare class TextTrackEventMap {

  /**
   * The `cuechange` event supplies a `Event` to a listener registered for this name.
   */
  cuechange: Event;
}
