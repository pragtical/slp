/**
 * The **`HTMLAudioElement`** interface provides access to the properties of <audio> elements, as well as methods to manipulate them.
 */
declare class HTMLAudioElement extends HTMLMediaElement {

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLAudioElement, ev: HTMLMediaElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLAudioElement, ev: HTMLMediaElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLAudioElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLAudioElement;

  /**
   * Construct an instance with `new HTMLAudioElement()`.
   *
   * The **`HTMLAudioElement`** interface provides access to the properties of <audio> elements, as well as methods to manipulate them.
   */
  constructor();
}
