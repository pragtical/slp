/**
 * **`PopStateEvent`** is an interface for the popstate event.
 */
declare class PopStateEvent extends Event {

  /**
   * The **`hasUAVisualTransition`** read-only property of the PopStateEvent interface returns true if the user agent performed a visual transition for this navigation before dispatching this event, or false otherwise.
   */
  hasUAVisualTransition: boolean;

  /**
   * The **`state`** read-only property of the PopStateEvent interface represents the state stored when the event was created.
   */
  state: any;

  /**
   * Prototype shared by instances of `PopStateEvent`. Use it to inspect the instance API.
   */
  static prototype: PopStateEvent;

  /**
   * Construct an instance with `new PopStateEvent(type, eventInitDict)`.
   *
   * **`PopStateEvent`** is an interface for the popstate event.
   */
  constructor(type: string, eventInitDict?: PopStateEventInit);
}
