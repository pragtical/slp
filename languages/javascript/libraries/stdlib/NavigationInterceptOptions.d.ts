/**
 * Options for navigation intercept. Pass to `NavigateEvent.intercept()`. Supported fields include `focusReset`, `handler`, `precommitHandler` and `scroll`.
 */
declare class NavigationInterceptOptions {

  /**
   * Optional focus reset for `NavigationInterceptOptions`. Pass to `NavigateEvent.intercept()`.
   */
  focusReset: NavigationFocusReset;

  /**
   * A callback function that defines what the navigation handling behavior should be; it returns a promise. This function will run after the `currentEntry` property has been updated.
   */
  handler: NavigationInterceptHandler;

  /**
   * A callback function that defines any behavior that should occur just before the navigation has committed; it accepts a `NavigationPrecommitController` object as an argument and returns a promise. This function will run before the `currentEntry` property has been updated.
   */
  precommitHandler: NavigationPrecommitHandler;

  /**
   * Optional scroll for `NavigationInterceptOptions`. Pass to `NavigateEvent.intercept()`.
   */
  scroll: NavigationScrollBehavior;
}
