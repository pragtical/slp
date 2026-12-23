/**
 * The **`NavigationCurrentEntryChangeEvent`** interface of the Navigation API is the event object for the currententrychange event, which fires when the Navigation.currentEntry has changed.
 */
declare class NavigationCurrentEntryChangeEvent extends Event {

  /**
   * The **`from`** read-only property of the NavigationCurrentEntryChangeEvent interface returns the NavigationHistoryEntry that was navigated from.
   */
  from: NavigationHistoryEntry;

  /**
   * The **`navigationType`** read-only property of the NavigationCurrentEntryChangeEvent interface returns the type of the navigation that resulted in the change. The property may be null if the change occurs due to Navigation.updateCurrentEntry().
   */
  navigationType: NavigationType | null;

  /**
   * Prototype shared by instances of `NavigationCurrentEntryChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: NavigationCurrentEntryChangeEvent;

  /**
   * Construct an instance with `new NavigationCurrentEntryChangeEvent(type, eventInitDict)`.
   *
   * The **`NavigationCurrentEntryChangeEvent`** interface of the Navigation API is the event object for the currententrychange event, which fires when the Navigation.currentEntry has changed.
   */
  constructor(type: string, eventInitDict: NavigationCurrentEntryChangeEventInit);
}
