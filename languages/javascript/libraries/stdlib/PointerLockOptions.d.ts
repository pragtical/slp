/**
 * Options for pointer lock. Pass to `Element.requestPointerLock()`. Supported fields include `unadjustedMovement`.
 */
declare class PointerLockOptions {

  /**
   * Disables OS-level adjustment for mouse acceleration, and accesses raw mouse input instead. The default value is `false`; setting it to `true` will disable mouse acceleration.
   */
  unadjustedMovement: boolean;
}
