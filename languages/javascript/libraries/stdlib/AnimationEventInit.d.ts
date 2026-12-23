/**
 * Pass an options object to `new AnimationEvent()`. Supported fields include `animationName`, `elapsedTime` and `pseudoElement`.
 */
declare class AnimationEventInit extends EventInit {

  /**
   * A string containing the value of the `animation-name` CSS property associated with the transition. It defaults to `""`.
   */
  animationName: string;

  /**
   * A `float` giving the amount of time the animation has been running, in seconds, when this event fired, excluding any time the animation was paused.
   */
  elapsedTime: number;

  /**
   * A string, starting with `"::"`, containing the name of the pseudo-element the animation runs on. If the animation doesn't run on a pseudo-element but on the element itself, specify an empty string: `""`. It defaults to `""`.
   */
  pseudoElement: string;
}
