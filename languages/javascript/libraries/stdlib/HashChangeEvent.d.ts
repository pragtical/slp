/**
 * The **`HashChangeEvent`** interface represents events that fire when the fragment identifier of the URL has changed.
 */
declare class HashChangeEvent extends Event {

  /**
   * The **`newURL`** read-only property of the HashChangeEvent interface returns the new URL to which the window is navigating.
   */
  newURL: string;

  /**
   * The **`oldURL`** read-only property of the HashChangeEvent interface returns the previous URL from which the window was navigated.
   */
  oldURL: string;

  /**
   * Prototype shared by instances of `HashChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: HashChangeEvent;

  /**
   * Construct an instance with `new HashChangeEvent(type, eventInitDict)`.
   *
   * The **`HashChangeEvent`** interface represents events that fire when the fragment identifier of the URL has changed.
   */
  constructor(type: string, eventInitDict?: HashChangeEventInit);
}
