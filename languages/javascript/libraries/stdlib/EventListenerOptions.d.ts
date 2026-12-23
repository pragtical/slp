/**
 * Options for event listener. Pass to `HTMLMetaElement.removeEventListener()` and `MediaStream.removeEventListener()`. Supported fields include `capture`.
 */
declare class EventListenerOptions {

  /**
   * A boolean value indicating that events of the specified type will be dispatched to the listener registered in the background before being dispatched to any `EventTarget` beneath it in the DOM tree. If not specified, defaults to `false`.
   */
  capture: boolean;
}
