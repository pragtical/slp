/**
 * Pass an options object to `new PopStateEvent()`. Supported fields include `hasUAVisualTransition` and `state`.
 */
declare class PopStateEventInit extends EventInit {

  /**
   * Set the initial `hasUAVisualTransition` value for `PopStateEvent`. The `hasUAVisualTransition` read-only property of the `PopStateEvent` interface returns `true` if the user agent performed a visual transition for this navigation before dispatching this event, or `false` otherwise.
   */
  hasUAVisualTransition: boolean;

  /**
   * An object representing the state. Practically it is a value provided by the call to `history.pushState()` or `history.replaceState()`. If not set, it defaults to `null`.
   */
  state: any;
}
