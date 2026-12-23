/**
 * The **`AnimationTimeline`** interface of the Web Animations API represents the timeline of an animation. This interface exists to define timeline features, inherited by other timeline types:
 */
declare class AnimationTimeline {

  /**
   * The **`currentTime`** read-only property of the Web Animations API's AnimationTimeline interface returns the timeline's current time in milliseconds, or null if the timeline is inactive.
   */
  currentTime: CSSNumberish | null;

  /**
   * The **`duration`** read-only property of the Web Animations API's AnimationTimeline interface returns the maximum value for this timeline or null.
   */
  duration: CSSNumberish | null;

  /**
   * Prototype shared by instances of `AnimationTimeline`. Use it to inspect the instance API.
   */
  static prototype: AnimationTimeline;

  /**
   * Construct an instance with `new AnimationTimeline()`.
   *
   * The **`AnimationTimeline`** interface of the Web Animations API represents the timeline of an animation. This interface exists to define timeline features, inherited by other timeline types:
   */
  constructor();
}
