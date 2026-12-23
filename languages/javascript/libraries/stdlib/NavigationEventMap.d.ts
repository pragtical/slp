/**
 * Navigation event map interface. Pass to `Navigation.addEventListener()` and `Navigation.removeEventListener()`.
 */
declare class NavigationEventMap {

  /**
   * The `currententrychange` event supplies a `NavigationCurrentEntryChangeEvent` to a listener registered for this name.
   */
  currententrychange: NavigationCurrentEntryChangeEvent;

  /**
   * The `navigate` event supplies a `NavigateEvent` to a listener registered for this name.
   */
  navigate: NavigateEvent;

  /**
   * The `navigateerror` event supplies a `ErrorEvent` to a listener registered for this name.
   */
  navigateerror: ErrorEvent;

  /**
   * The `navigatesuccess` event supplies a `Event` to a listener registered for this name.
   */
  navigatesuccess: Event;
}
