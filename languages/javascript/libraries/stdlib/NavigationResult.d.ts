/**
 * Navigation result interface. Returned by `Navigation.back()` and `Navigation.forward()`.
 */
declare class NavigationResult {

  /**
   * A `Promise` which will fulfill when the visible URL has changed and a new `NavigationHistoryEntry` has been created.
   */
  committed: Promise<NavigationHistoryEntry>;

  /**
   * A `Promise` which will fulfill when all promises returned by the `intercept()` handler are fulfilled. This is equivalent to the `NavigationTransition.finished` promise fulfilling, when the `navigatesuccess` event fires.
   */
  finished: Promise<NavigationHistoryEntry>;
}
