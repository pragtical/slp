/**
 * Extends `BaseAudioContextEventMap` with offline audio context event map behavior. Pass to `OfflineAudioContext.addEventListener()` and `OfflineAudioContext.removeEventListener()`.
 */
declare class OfflineAudioContextEventMap extends BaseAudioContextEventMap {

  /**
   * The `complete` event supplies a `OfflineAudioCompletionEvent` to a listener registered for this name.
   */
  complete: OfflineAudioCompletionEvent;
}
