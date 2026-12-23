/**
 * Pass an options object to `new CustomEvent()`. Supported fields include `detail`.
 */
declare class CustomEventInit extends EventInit {

  /**
   * An event-dependent value associated with the event. This value is then available to the handler using the `CustomEvent.detail` property.
   */
  detail: T;
}
