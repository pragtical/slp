/**
 * Pass an options object to `new NavigateEvent()`. Include `destination` and `signal`.
 */
declare class NavigateEventInit extends EventInit {

  /**
   * A boolean defining whether the navigation can be intercepted or not (e.g., you can't intercept a cross-origin navigation). Defaults to `false`.
   */
  canIntercept: boolean;

  /**
   * A `NavigationDestination` object representing the location being navigated to.
   */
  destination: NavigationDestination;

  /**
   * The filename of the file requested for download, in the case of a download navigation (e.g., an `a` or `area` element with a `download` attribute). Defaults to `null`.
   */
  downloadRequest: string | null;

  /**
   * The `FormData` object representing the submitted data in the case of a `POST` form submission. Defaults to `null`.
   */
  formData: FormData | null;

  /**
   * A boolean defining whether the user agent has performed a visual transition for this navigation before dispatching this event. Defaults to `false`.
   */
  hasUAVisualTransition: boolean;

  /**
   * A boolean defining if the navigation is a fragment navigation (i.e., to a fragment identifier in the same document). Defaults to `false`.
   */
  hashChange: boolean;

  /**
   * The `info` data value passed by the initiating navigation operation (e.g., `Navigation.back()`, or `Navigation.navigate()`).
   */
  info: any;

  /**
   * The type of the navigation. Possible values — `push`, `reload`, `replace`, and `traverse`. Defaults to `push`.
   */
  navigationType: NavigationType;

  /**
   * An `AbortSignal`, which will become aborted if the navigation is canceled (e.g., by the user pressing the browser's "Stop" button, or another navigation starting and thus canceling the ongoing one).
   */
  signal: AbortSignal;

  /**
   * An `Element` object representing the initiating element in cases where the navigation was initiated by an element, or `null` if the navigation was not initiated by an element. Defaults to `null`.
   */
  sourceElement: Element | null;

  /**
   * A boolean defining whether the navigation was initiated by the user (e.g., by clicking a link, submitting a form, or pressing the browser's "Back"/"Forward" buttons). Defaults to `false`.
   */
  userInitiated: boolean;
}
