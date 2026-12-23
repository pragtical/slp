/**
 * The **`ToggleEvent`** interface represents an event that fires when a popover element is toggled between being shown and hidden.
 */
declare class ToggleEvent extends Event {

  /**
   * The **`newState`** read-only property of the ToggleEvent interface is a string representing the state the element is transitioning to.
   */
  newState: string;

  /**
   * The **`oldState`** read-only property of the ToggleEvent interface is a string representing the state the element is transitioning from.
   */
  oldState: string;

  /**
   * The **`source`** read-only property of the ToggleEvent interface is an Element object instance representing the HTML popover control element that initiated the toggle.
   */
  source: Element | null;

  /**
   * Prototype shared by instances of `ToggleEvent`. Use it to inspect the instance API.
   */
  static prototype: ToggleEvent;

  /**
   * Construct an instance with `new ToggleEvent(type, eventInitDict)`.
   *
   * The **`ToggleEvent`** interface represents an event that fires when a popover element is toggled between being shown and hidden.
   */
  constructor(type: string, eventInitDict?: ToggleEventInit);
}
