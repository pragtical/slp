/**
 * Extends `HTMLElementEventMap` with HTML media element event map behavior. Pass to `HTMLMediaElement.addEventListener()` and `HTMLMediaElement.removeEventListener()`.
 */
declare class HTMLMediaElementEventMap extends HTMLElementEventMap {

  /**
   * The `encrypted` event supplies a `MediaEncryptedEvent` to a listener registered for this name.
   */
  encrypted: MediaEncryptedEvent;

  /**
   * The `waitingforkey` event supplies a `Event` to a listener registered for this name.
   */
  waitingforkey: Event;
}
