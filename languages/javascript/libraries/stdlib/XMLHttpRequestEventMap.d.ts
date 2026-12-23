/**
 * Extends `XMLHttpRequestEventTargetEventMap` with XML HTTP request event map behavior. Pass to `XMLHttpRequest.addEventListener()` and `XMLHttpRequest.removeEventListener()`.
 */
declare class XMLHttpRequestEventMap extends XMLHttpRequestEventTargetEventMap {

  /**
   * The `readystatechange` event supplies a `Event` to a listener registered for this name.
   */
  readystatechange: Event;
}
