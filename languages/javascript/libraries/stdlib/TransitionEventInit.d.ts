/**
 * Pass an options object to `new TransitionEvent()`. Supported fields include `elapsedTime`, `propertyName` and `pseudoElement`.
 */
declare class TransitionEventInit extends EventInit {

  /**
   * Set the initial `elapsedTime` value for `TransitionEvent`. The `TransitionEvent.elapsedTime` read-only property is a `float` giving the amount of time the animation has been running, in seconds, when this event fired. This value is not affected by the `transition-delay` property.
   */
  elapsedTime: number;

  /**
   * A string containing the name of the CSS property associated with the transition.
   */
  propertyName: string;

  /**
   * A string, defaulting with `"::"`, containing the name of the pseudo-element the animation runs on.
   */
  pseudoElement: string;
}
