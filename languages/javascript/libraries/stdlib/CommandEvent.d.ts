/**
 * The **`CommandEvent`** interface represents an event notifying the user when a button element with valid commandForElement and command attributes is about to invoke an interactive element.
 */
declare class CommandEvent extends Event {

  /**
   * The **`command`** read-only property of the CommandEvent interface returns a string containing the value of the command property at the time the event was dispatched.
   */
  command: string;

  /**
   * The **`source`** read-only property of the CommandEvent interface returns an EventTarget representing the control that invoked the given command.
   */
  source: Element | null;

  /**
   * Prototype shared by instances of `CommandEvent`. Use it to inspect the instance API.
   */
  static prototype: CommandEvent;

  /**
   * Construct an instance with `new CommandEvent(type, eventInitDict)`.
   *
   * The **`CommandEvent`** interface represents an event notifying the user when a button element with valid commandForElement and command attributes is about to invoke an interactive element.
   */
  constructor(type: string, eventInitDict?: CommandEventInit);
}
