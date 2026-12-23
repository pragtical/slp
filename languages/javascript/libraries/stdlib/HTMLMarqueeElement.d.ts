/**
 * The **`HTMLMarqueeElement`** interface provides methods to manipulate <marquee> elements.
 */
declare class HTMLMarqueeElement extends HTMLElement {

  /**
   * Reflects the `behavior` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  behavior: string;

  /**
   * Reflects the `bgcolor` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  bgColor: string;

  /**
   * Reflects the `direction` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  direction: string;

  /**
   * A number, in media pixels, representing the height of the video frame (the visible decoded pixels, without aspect ratio adjustments).
   */
  height: string;

  /**
   * Reflects the `hspace` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  hspace: number;

  /**
   * Reflects the `loop` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  loop: number;

  /**
   * Reflects the `scrollamount` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  scrollAmount: number;

  /**
   * Reflects the `scrolldelay` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  scrollDelay: number;

  /**
   * Reflects the `truespeed` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  trueSpeed: boolean;

  /**
   * Reflects the `vspace` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  vspace: number;

  /**
   * A number, in media pixels, representing the width of the video frame (the visible decoded pixels, without aspect ratio adjustments).
   */
  width: string;

  /**
   * Fires when the marquee starts scrolling.
   */
  start(): void;

  /**
   * Reflects the `stop` setting for the legacy `<marquee>` element. Prefer modern HTML and CSS for new documents.
   */
  stop(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLMarqueeElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLMarqueeElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLMarqueeElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLMarqueeElement;

  /**
   * Construct an instance with `new HTMLMarqueeElement()`.
   *
   * The **`HTMLMarqueeElement`** interface provides methods to manipulate <marquee> elements.
   */
  constructor();
}
