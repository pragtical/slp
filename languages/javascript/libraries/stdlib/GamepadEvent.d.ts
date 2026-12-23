/**
 * The **`GamepadEvent`** interface of the Gamepad API contains references to gamepads connected to the system, which is what the gamepad events gamepadconnected and gamepaddisconnected are fired in response to.
 */
declare class GamepadEvent extends Event {

  /**
   * The **`GamepadEvent.gamepad`** property of the GamepadEvent interface returns a Gamepad object, providing access to the associated gamepad data for fired gamepadconnected and gamepaddisconnected events.
   */
  gamepad: Gamepad;

  /**
   * Prototype shared by instances of `GamepadEvent`. Use it to inspect the instance API.
   */
  static prototype: GamepadEvent;

  /**
   * Construct an instance with `new GamepadEvent(type, eventInitDict)`.
   *
   * The **`GamepadEvent`** interface of the Gamepad API contains references to gamepads connected to the system, which is what the gamepad events gamepadconnected and gamepaddisconnected are fired in response to.
   */
  constructor(type: string, eventInitDict?: GamepadEventInit);
}
