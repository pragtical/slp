/**
 * Pass an options object to `new UIEvent()`. Supported fields include `detail`, `view` and `which`.
 */
declare class UIEventInit extends EventInit {

  /**
   * A number that is an event-dependent value associated with the event.
   */
  detail: number;

  /**
   * The `Window` associated with the event. Its default value is `null`.
   */
  view: Window | null;

  /**
   * Set the initial `which` value for `UIEvent`. The `UIEvent.which` read-only property of the `UIEvent` interface returns a number that indicates which button was pressed on the mouse, or the numeric `keyCode` or the character code (`charCode`) of the key pressed on the keyboard.
   */
  which: number;
}
