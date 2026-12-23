/**
 * The **`GamepadButton`** interface defines an individual button of a gamepad or other controller, allowing access to the current state of different types of buttons available on the control device.
 */
declare class GamepadButton {

  /**
   * The **`GamepadButton.pressed`** property of the GamepadButton interface returns a boolean indicating whether the button is currently pressed (true) or unpressed (false).
   */
  pressed: boolean;

  /**
   * The **`touched`** property of the GamepadButton interface returns a boolean indicating whether a button capable of detecting touch is currently touched (true) or not touched (false).
   */
  touched: boolean;

  /**
   * The **`GamepadButton.value`** property of the GamepadButton interface returns a double value used to represent the current state of analog buttons on many modern gamepads, such as the triggers.
   */
  value: number;

  /**
   * Prototype shared by instances of `GamepadButton`. Use it to inspect the instance API.
   */
  static prototype: GamepadButton;

  /**
   * Construct an instance with `new GamepadButton()`.
   *
   * The **`GamepadButton`** interface defines an individual button of a gamepad or other controller, allowing access to the current state of different types of buttons available on the control device.
   */
  constructor();
}
