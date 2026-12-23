/**
 * The **`Navigation`** interface of the Navigation API allows control over all navigation actions for the current window in one central place, including initiating navigations programmatically, examining navigation history entries, and managing navigations as they happen.
 */
declare class Navigation extends EventTarget {

  /**
   * The **`activation`** read-only property of the Navigation interface returns a NavigationActivation object containing information about the most recent cross-document navigation, which "activated" this Document. The property will stay constant during same-document navigations.
   */
  activation: NavigationActivation | null;

  /**
   * The **`canGoBack`** read-only property of the Navigation interface returns true if it is possible to navigate backwards in the navigation history (i.e., the currentEntry is not the first one in the history entry list), and false if it is not.
   */
  canGoBack: boolean;

  /**
   * The **`canGoForward`** read-only property of the Navigation interface returns true if it is possible to navigate forwards in the navigation history (i.e., the currentEntry is not the last one in the history entry list), and false if it is not.
   */
  canGoForward: boolean;

  /**
   * The **`currentEntry`** read-only property of the Navigation interface returns a NavigationHistoryEntry object representing the location the user is currently navigated to right now.
   */
  currentEntry: NavigationHistoryEntry | null;

  /**
   * Assign a callback for the `currententrychange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigation/currententrychange_event)
   */
  oncurrententrychange: ((this: Navigation, ev: NavigationCurrentEntryChangeEvent) => any) | null;

  /**
   * Assign a callback for the `navigate` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigation/navigate_event)
   */
  onnavigate: ((this: Navigation, ev: NavigateEvent) => any) | null;

  /**
   * Assign a callback for the `navigateerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigation/navigateerror_event)
   */
  onnavigateerror: ((this: Navigation, ev: ErrorEvent) => any) | null;

  /**
   * Assign a callback for the `navigatesuccess` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigation/navigatesuccess_event)
   */
  onnavigatesuccess: ((this: Navigation, ev: Event) => any) | null;

  /**
   * The **`transition`** read-only property of the Navigation interface returns a NavigationTransition object representing the status of an in-progress navigation, which can be used to track it.
   */
  transition: NavigationTransition | null;

  /**
   * The **`back()`** method of the Navigation interface navigates backwards by one entry in the navigation history.
   */
  back(options?: NavigationOptions): NavigationResult;

  /**
   * The **`entries()`** method of the Navigation interface returns an array of NavigationHistoryEntry objects representing all existing history entries.
   */
  entries(): NavigationHistoryEntry[];

  /**
   * The **`forward()`** method of the Navigation interface navigates forwards by one entry in the navigation history.
   */
  forward(options?: NavigationOptions): NavigationResult;

  /**
   * The **`navigate()`** method of the Navigation interface navigates to a specific URL, updating any provided state in the history entries list.
   */
  navigate(url: string | URL, options?: NavigationNavigateOptions): NavigationResult;

  /**
   * The **`reload()`** method of the Navigation interface reloads the current URL, updating any provided state in the history entries list.
   */
  reload(options?: NavigationReloadOptions): NavigationResult;

  /**
   * The **`traverseTo()`** method of the Navigation interface navigates to the NavigationHistoryEntry identified by the given key.
   */
  traverseTo(key: string, options?: NavigationOptions): NavigationResult;

  /**
   * The **`updateCurrentEntry()`** method of the Navigation interface updates the state of the currentEntry; used in cases where the state change will be independent of a navigation or reload.
   */
  updateCurrentEntry(options: NavigationUpdateCurrentEntryOptions): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Navigation, ev: NavigationEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Navigation, ev: NavigationEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Navigation`. Use it to inspect the instance API.
   */
  static prototype: Navigation;

  /**
   * Construct an instance with `new Navigation()`.
   *
   * The **`Navigation`** interface of the Navigation API allows control over all navigation actions for the current window in one central place, including initiating navigations programmatically, examining navigation history entries, and managing navigations as they happen.
   */
  constructor();
}
