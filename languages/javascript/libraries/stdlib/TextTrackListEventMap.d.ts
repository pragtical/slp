/**
 * Text track list event map interface. Pass to `TextTrackList.addEventListener()` and `TextTrackList.removeEventListener()`.
 */
declare class TextTrackListEventMap {

  /**
   * The `addtrack` event supplies a `TrackEvent` to a listener registered for this name.
   */
  addtrack: TrackEvent;

  /**
   * The `change` event supplies a `Event` to a listener registered for this name.
   */
  change: Event;

  /**
   * The `removetrack` event supplies a `TrackEvent` to a listener registered for this name.
   */
  removetrack: TrackEvent;
}
