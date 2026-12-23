/**
 * The **`UserActivation`** interface provides information about whether a user is currently interacting with the page, or has completed an interaction since page load.
 */
declare class UserActivation {

  /**
   * The read-only **`hasBeenActive`** property of the UserActivation interface indicates whether the current window has sticky user activation.
   */
  hasBeenActive: boolean;

  /**
   * The read-only **`isActive`** property of the UserActivation interface indicates whether the current window has transient user activation.
   */
  isActive: boolean;

  /**
   * Prototype shared by instances of `UserActivation`. Use it to inspect the instance API.
   */
  static prototype: UserActivation;

  /**
   * Construct an instance with `new UserActivation()`.
   *
   * The **`UserActivation`** interface provides information about whether a user is currently interacting with the page, or has completed an interaction since page load.
   */
  constructor();
}
