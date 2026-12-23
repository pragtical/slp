/**
 * Pass an options object to `new MouseEvent()`. Supported fields include `button`, `buttons`, `clientX` and `clientY`.
 */
declare class MouseEventInit extends EventModifierInit {

  /**
   * Set the initial `button` value for `MouseEvent`. The `MouseEvent.button` read-only property indicates which button was pressed or released on the mouse to trigger the event.
   */
  button: number;

  /**
   * Set the initial `buttons` value for `MouseEvent`. The `MouseEvent.buttons` read-only property indicates which buttons are pressed on the mouse (or other input device) when a mouse event is triggered.
   */
  buttons: number;

  /**
   * A number, defaulting to `0`, that is the horizontal position of the mouse event on the client window of user's screen;
   */
  clientX: number;

  /**
   * A number, defaulting to `0`, that is the vertical position of the mouse event on the client window of the user's screen;
   */
  clientY: number;

  /**
   * Set the initial `movementX` value for `MouseEvent`. The `movementX` read-only property of the `MouseEvent` interface provides the difference in the X coordinate of the mouse (or pointer) between the given move event and the previous move event of the same type.
   */
  movementX: number;

  /**
   * Set the initial `movementY` value for `MouseEvent`. The `movementY` read-only property of the `MouseEvent` interface provides the difference in the Y coordinate of the mouse (or pointer) between the given move event and the previous move event of the same type.
   */
  movementY: number;

  /**
   * An `EventTarget`, defaulting to `null` that is the element just left
   */
  relatedTarget: EventTarget | null;

  /**
   * A number, defaulting to `0`, that is the horizontal position of the mouse event on the user's screen;
   */
  screenX: number;

  /**
   * A number, defaulting to `0`, that is the vertical position of the mouse event on the user's screen;
   */
  screenY: number;
}
