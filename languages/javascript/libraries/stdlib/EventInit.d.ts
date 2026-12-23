/**
 * Pass an options object to `new Event()`. Supported fields include `bubbles`, `cancelable` and `composed`.
 */
declare class EventInit {

  /**
   * Set the initial `bubbles` value for `Event`. The `bubbles` read-only property of the `Event` interface indicates whether the event bubbles up through the DOM tree or not.
   */
  bubbles: boolean;

  /**
   * Set the initial `cancelable` value for `Event`. The `cancelable` read-only property of the `Event` interface indicates whether the event can be canceled, and therefore prevented as if the event never happened.
   */
  cancelable: boolean;

  /**
   * Set the initial `composed` value for `Event`. The read-only `composed` property of the `Event` interface returns a boolean value which indicates whether or not the event will propagate across the shadow DOM boundary into the standard DOM.
   */
  composed: boolean;
}
