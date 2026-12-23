/**
 * Base audio context event map interface. Pass to `BaseAudioContext.addEventListener()` and `BaseAudioContext.removeEventListener()`.
 */
declare class BaseAudioContextEventMap {

  /**
   * The `statechange` event supplies a `Event` to a listener registered for this name.
   */
  statechange: Event;
}
