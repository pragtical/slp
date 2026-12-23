/**
 * Text track cue event map interface. Pass to `TextTrackCue.addEventListener()` and `TextTrackCue.removeEventListener()`.
 */
declare class TextTrackCueEventMap {

  /**
   * The `enter` event supplies a `Event` to a listener registered for this name.
   */
  enter: Event;

  /**
   * The `exit` event supplies a `Event` to a listener registered for this name.
   */
  exit: Event;
}
