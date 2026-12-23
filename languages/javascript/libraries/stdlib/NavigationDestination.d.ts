/**
 * The **`NavigationDestination`** interface of the Navigation API represents the destination being navigated to in the current navigation.
 */
declare class NavigationDestination {

  /**
   * The **`id`** read-only property of the NavigationDestination interface returns the id value of the destination NavigationHistoryEntry if the NavigateEvent.navigationType is traverse, or an empty string otherwise.
   */
  id: string;

  /**
   * The **`index`** read-only property of the NavigationDestination interface returns the index value of the destination NavigationHistoryEntry if the NavigateEvent.navigationType is traverse, or -1 otherwise.
   */
  index: number;

  /**
   * The **`key`** read-only property of the NavigationDestination interface returns the key value of the destination NavigationHistoryEntry if the NavigateEvent.navigationType is traverse, or an empty string otherwise.
   */
  key: string;

  /**
   * The **`sameDocument`** read-only property of the NavigationDestination interface returns true if the navigation is to the same document as the current Document value, or false otherwise.
   */
  sameDocument: boolean;

  /**
   * The **`url`** read-only property of the NavigationDestination interface returns the URL being navigated to.
   */
  url: string;

  /**
   * The **`getState()`** method of the NavigationDestination interface returns a clone of the developer-supplied state associated with the destination NavigationHistoryEntry, or navigation operation (e.g., navigate()) as appropriate.
   */
  getState(): any;

  /**
   * Prototype shared by instances of `NavigationDestination`. Use it to inspect the instance API.
   */
  static prototype: NavigationDestination;

  /**
   * Construct an instance with `new NavigationDestination()`.
   *
   * The **`NavigationDestination`** interface of the Navigation API represents the destination being navigated to in the current navigation.
   */
  constructor();
}
