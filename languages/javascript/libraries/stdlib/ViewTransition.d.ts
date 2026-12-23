/**
 * The **`ViewTransition`** interface of the View Transition API represents an active view transition, and provides functionality to react to the transition reaching different states (e.g., ready to run the animation, or animation finished) or skip the transition altogether.
 */
declare class ViewTransition {

  /**
   * The **`finished`** read-only property of the ViewTransition interface is a Promise that fulfills once the transition animation is finished, and the new page view is visible and interactive to the user.
   */
  finished: Promise<void>;

  /**
   * The **`ready`** read-only property of the ViewTransition interface is a Promise that fulfills once the pseudo-element tree is created and the transition animation is about to start.
   */
  ready: Promise<void>;

  /**
   * The **`types`** read-only property of the ViewTransition interface is a ViewTransitionTypeSet that allows the types set on the view transition to be accessed and modified.
   */
  types: ViewTransitionTypeSet;

  /**
   * The **`updateCallbackDone`** read-only property of the ViewTransition interface is a Promise that fulfills when the promise returned by the document.startViewTransition() method's callback fulfills, or rejects when it rejects.
   */
  updateCallbackDone: Promise<void>;

  /**
   * The **`skipTransition()`** method of the ViewTransition interface skips the animation part of the view transition, but doesn't skip running the associated view update.
   */
  skipTransition(): void;

  /**
   * Prototype shared by instances of `ViewTransition`. Use it to inspect the instance API.
   */
  static prototype: ViewTransition;

  /**
   * Construct an instance with `new ViewTransition()`.
   *
   * The **`ViewTransition`** interface of the View Transition API represents an active view transition, and provides functionality to react to the transition reaching different states (e.g., ready to run the animation, or animation finished) or skip the transition altogether.
   */
  constructor();
}
