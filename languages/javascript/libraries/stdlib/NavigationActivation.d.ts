/**
 * The **`NavigationActivation`** interface of the Navigation API represents a recent cross-document navigation. It contains the navigation type and outgoing and inbound document history entries.
 */
declare class NavigationActivation {

  /**
   * The **`entry`** read-only property of the NavigationActivation interface contains a NavigationHistoryEntry object representing the history entry for the inbound ("to") document in the navigation. This is equivalent to the Navigation.currentEntry property at the moment the inbound document was activated.
   */
  entry: NavigationHistoryEntry;

  /**
   * The **`from`** read-only property of the NavigationActivation interface contains a NavigationHistoryEntry object representing the history entry for the outgoing ("from") document in the navigation.
   */
  from: NavigationHistoryEntry | null;

  /**
   * The **`navigationType`** read-only property of the NavigationActivation interface contains a string indicating the type of navigation.
   */
  navigationType: NavigationType;

  /**
   * Prototype shared by instances of `NavigationActivation`. Use it to inspect the instance API.
   */
  static prototype: NavigationActivation;

  /**
   * Construct an instance with `new NavigationActivation()`.
   *
   * The **`NavigationActivation`** interface of the Navigation API represents a recent cross-document navigation. It contains the navigation type and outgoing and inbound document history entries.
   */
  constructor();
}
