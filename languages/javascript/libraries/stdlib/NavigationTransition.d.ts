/**
 * The **`NavigationTransition`** interface of the Navigation API represents an ongoing navigation, that is, a navigation that hasn't yet reached the navigatesuccess or navigateerror stage.
 */
declare class NavigationTransition {

  /**
   * The `committed` read-only property of the `NavigationTransition` interface returns a `Promise` that fulfills when `Navigation.currentEntry` is updated and the new URL is displayed in the browser, marking the navigation as committed. This happens after all precommit handlers for the navigation are fulfilled.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/NavigationTransition/committed)
   */
  committed: Promise<void>;

  /**
   * The **`finished`** read-only property of the NavigationTransition interface returns a Promise that fulfills at the same time the navigatesuccess event fires, or rejects at the same time the navigateerror event fires.
   */
  finished: Promise<void>;

  /**
   * The **`from`** read-only property of the NavigationTransition interface returns the NavigationHistoryEntry that the transition is coming from.
   */
  from: NavigationHistoryEntry;

  /**
   * The **`navigationType`** read-only property of the NavigationTransition interface returns the type of the ongoing navigation.
   */
  navigationType: NavigationType;

  /**
   * Prototype shared by instances of `NavigationTransition`. Use it to inspect the instance API.
   */
  static prototype: NavigationTransition;

  /**
   * Construct an instance with `new NavigationTransition()`.
   *
   * The **`NavigationTransition`** interface of the Navigation API represents an ongoing navigation, that is, a navigation that hasn't yet reached the navigatesuccess or navigateerror stage.
   */
  constructor();
}
