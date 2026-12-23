/**
 * Pass an options object to `new AnimationPlaybackEvent()`. Supported fields include `currentTime` and `timelineTime`.
 */
declare class AnimationPlaybackEventInit extends EventInit {

  /**
   * Set the initial `currentTime` value for `AnimationPlaybackEvent`. The `currentTime` read-only property of the `AnimationPlaybackEvent` interface represents the current time of the animation that generated the event at the moment the event is queued. For browser-generated `cancel` events, the value is `null`.
   */
  currentTime: CSSNumberish | null;

  /**
   * Set the initial `timelineTime` value for `AnimationPlaybackEvent`. The `timelineTime` read-only property of the `AnimationPlaybackEvent` interface represents the time value of the animation's `timeline` at the moment the event is queued. This will be unresolved if the animation was not associated with a timeline at the time the event was generated or if the associated timeline was inactive.
   */
  timelineTime: CSSNumberish | null;
}
