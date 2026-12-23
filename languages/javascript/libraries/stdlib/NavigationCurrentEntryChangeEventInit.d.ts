/**
 * Pass an options object to `new NavigationCurrentEntryChangeEvent()`. Include `from`.
 */
declare class NavigationCurrentEntryChangeEventInit extends EventInit {

  /**
   * A `NavigationHistoryEntry` object representing the location being navigated to.
   */
  from: NavigationHistoryEntry;

  /**
   * The type of the navigation that resulted in the change. Possible values are `push`, `reload`, `replace`, and `traverse`. Defaults to `null`.
   */
  navigationType: NavigationType | null;
}
