/**
 * The **`NavigationPrecommitController`** interface of the Navigation API is passed as an argument to a navigation precommit handler callback.
 */
declare class NavigationPrecommitController {

  /**
   * The **`addHandler()`** method of the NavigationPrecommitController interface allows you to dynamically add a handler callback function in precommit code, which will then be run after the navigation has committed.
   */
  addHandler(handler: NavigationInterceptHandler): void;

  /**
   * The **`redirect()`** method of the NavigationPrecommitController interface redirects the browser to a specified URL and specifies history behavior and any desired state information.
   */
  redirect(url: string | URL, options?: NavigationNavigateOptions): void;

  /**
   * Prototype shared by instances of `NavigationPrecommitController`. Use it to inspect the instance API.
   */
  static prototype: NavigationPrecommitController;

  /**
   * Construct an instance with `new NavigationPrecommitController()`.
   *
   * The **`NavigationPrecommitController`** interface of the Navigation API is passed as an argument to a navigation precommit handler callback.
   */
  constructor();
}
