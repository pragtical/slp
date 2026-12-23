/**
 * The **`TransitionEvent`** interface represents events providing information related to transitions.
 */
declare class TransitionEvent extends Event {

  /**
   * The **`TransitionEvent.elapsedTime`** read-only property is a float giving the amount of time the animation has been running, in seconds, when this event fired. This value is not affected by the transition-delay property.
   */
  elapsedTime: number;

  /**
   * The **`propertyName`** read-only property of TransitionEvent objects is a string containing the name of the CSS property associated with the transition.
   */
  propertyName: string;

  /**
   * The **`TransitionEvent.pseudoElement`** read-only property is a string, starting with '::', containing the name of the pseudo-element the animation runs on. If the transition doesn't run on a pseudo-element but on the element, an empty string: "".
   */
  pseudoElement: string;

  /**
   * Prototype shared by instances of `TransitionEvent`. Use it to inspect the instance API.
   */
  static prototype: TransitionEvent;

  /**
   * Construct an instance with `new TransitionEvent(type, transitionEventInitDict)`.
   *
   * The **`TransitionEvent`** interface represents events providing information related to transitions.
   */
  constructor(type: string, transitionEventInitDict?: TransitionEventInit);
}
