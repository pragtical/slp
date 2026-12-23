/**
 * Options for gamepad effect. Pass to `GamepadHapticActuator.playEffect()`. Supported fields include `duration`, `leftTrigger`, `rightTrigger` and `startDelay`.
 */
declare class GamepadEffectParameters {

  /**
   * The duration of the effect in milliseconds.
   */
  duration: number;

  /**
   * The rumble intensity of the bottom-left front trigger, normalized to the range between `0.0` and `1.0`.
   */
  leftTrigger: number;

  /**
   * The rumble intensity of the bottom-right front trigger, normalized to the range between `0.0` and `1.0`.
   */
  rightTrigger: number;

  /**
   * The delay in milliseconds before the effect is started.
   */
  startDelay: number;

  /**
   * The rumble intensity of the low-frequency (strong) rumble motors, normalized to the range between `0.0` and `1.0`.
   */
  strongMagnitude: number;

  /**
   * The rumble intensity of the high-frequency (weak) rumble motors, normalized to the range between `0.0` and `1.0`.
   */
  weakMagnitude: number;
}
