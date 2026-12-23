/**
 * Pass an options object to `new GamepadEvent()`. Supported fields include `gamepad`.
 */
declare class GamepadEventInit extends EventInit {

  /**
   * A `Gamepad` object describing the gamepad associated with the event.
   */
  gamepad: Gamepad | null;
}
