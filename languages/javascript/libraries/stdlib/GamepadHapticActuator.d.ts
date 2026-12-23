/**
 * The **`GamepadHapticActuator`** interface of the Gamepad API represents hardware in the controller designed to provide haptic feedback to the user (if available), most commonly vibration hardware.
 */
declare class GamepadHapticActuator {

  /**
   * The **`playEffect()`** method of the GamepadHapticActuator interface causes the hardware to play a specific vibration effect.
   */
  playEffect(type: GamepadHapticEffectType, params?: GamepadEffectParameters): Promise<GamepadHapticsResult>;

  /**
   * The **`reset()`** method of the GamepadHapticActuator interface stops the hardware from playing an active vibration effect.
   */
  reset(): Promise<GamepadHapticsResult>;

  /**
   * Prototype shared by instances of `GamepadHapticActuator`. Use it to inspect the instance API.
   */
  static prototype: GamepadHapticActuator;

  /**
   * Construct an instance with `new GamepadHapticActuator()`.
   *
   * The **`GamepadHapticActuator`** interface of the Gamepad API represents hardware in the controller designed to provide haptic feedback to the user (if available), most commonly vibration hardware.
   */
  constructor();
}
