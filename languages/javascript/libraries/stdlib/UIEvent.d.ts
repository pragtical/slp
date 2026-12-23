/**
 * The **`UIEvent`** interface represents simple user interface events. It is part of the UI Events API, which includes various event types and interfaces related to user interactions.
 */
declare class UIEvent extends Event {

  /**
   * The **`UIEvent.detail`** read-only property, when non-zero, provides the current (or next, depending on the event) click count.
   */
  detail: number;

  /**
   * The **`UIEvent.view`** read-only property returns the WindowProxy object from which the event was generated. In browsers, this is the Window object the event happened in.
   */
  view: Window | null;

  /**
   * The **`UIEvent.which`** read-only property of the UIEvent interface returns a number that indicates which button was pressed on the mouse, or the numeric keyCode or the character code (charCode) of the key pressed on the keyboard.
   */
  which: number;

  /**
   * The **`UIEvent.initUIEvent()`** method initializes a UI event once it's been created.
   */
  initUIEvent(typeArg: string, bubblesArg?: boolean, cancelableArg?: boolean, viewArg?: Window | null, detailArg?: number): void;

  /**
   * Prototype shared by instances of `UIEvent`. Use it to inspect the instance API.
   */
  static prototype: UIEvent;

  /**
   * Construct an instance with `new UIEvent(type, eventInitDict)`.
   *
   * The **`UIEvent`** interface represents simple user interface events. It is part of the UI Events API, which includes various event types and interfaces related to user interactions.
   */
  constructor(type: string, eventInitDict?: UIEventInit);
}
