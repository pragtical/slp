/**
 * Animation event map interface. Pass to `Animation.addEventListener()` and `Animation.removeEventListener()`.
 */
declare class AnimationEventMap {

  /**
   * The `cancel` event supplies a `AnimationPlaybackEvent` to a listener registered for this name.
   */
  cancel: AnimationPlaybackEvent;

  /**
   * The `finish` event supplies a `AnimationPlaybackEvent` to a listener registered for this name.
   */
  finish: AnimationPlaybackEvent;

  /**
   * The `remove` event supplies a `AnimationPlaybackEvent` to a listener registered for this name.
   */
  remove: AnimationPlaybackEvent;
}
