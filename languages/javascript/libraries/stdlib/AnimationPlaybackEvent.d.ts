/**
 * The **`AnimationPlaybackEvent`** interface of the Web Animations API represents animation events.
 */
declare class AnimationPlaybackEvent extends Event {

  /**
   * The **`currentTime`** read-only property of the AnimationPlaybackEvent interface represents the current time of the animation that generated the event at the moment the event is queued. This will be unresolved if the animation was idle at the time the event was generated.
   */
  currentTime: CSSNumberish | null;

  /**
   * The **`timelineTime`** read-only property of the AnimationPlaybackEvent interface represents the time value of the animation's timeline at the moment the event is queued. This will be unresolved if the animation was not associated with a timeline at the time the event was generated or if the associated timeline was inactive.
   */
  timelineTime: CSSNumberish | null;

  /**
   * Prototype shared by instances of `AnimationPlaybackEvent`. Use it to inspect the instance API.
   */
  static prototype: AnimationPlaybackEvent;

  /**
   * Construct an instance with `new AnimationPlaybackEvent(type, eventInitDict)`.
   *
   * The **`AnimationPlaybackEvent`** interface of the Web Animations API represents animation events.
   */
  constructor(type: string, eventInitDict?: AnimationPlaybackEventInit);
}
