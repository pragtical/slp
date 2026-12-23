/**
 * The **`HTMLBodyElement`** interface provides special properties (beyond those inherited from the regular HTMLElement interface) for manipulating <body> elements.
 */
declare class HTMLBodyElement extends HTMLElement,WindowEventHandlers {

  /**
   * Reflects the `alink` setting for the legacy `<body>` element. Prefer modern HTML and CSS for new documents.
   */
  aLink: string;

  /**
   * Tasks that are not time-critical.
   */
  background: string;

  /**
   * Reflects the `bgcolor` setting for the legacy `<body>` element. Prefer modern HTML and CSS for new documents.
   */
  bgColor: string;

  /**
   * Reflects the `link` setting for the legacy `<body>` element. Prefer modern HTML and CSS for new documents.
   */
  link: string;

  /**
   * Reflects the `text` setting for the legacy `<body>` element. Prefer modern HTML and CSS for new documents.
   */
  text: string;

  /**
   * Reflects the `vlink` setting for the legacy `<body>` element. Prefer modern HTML and CSS for new documents.
   */
  vLink: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLBodyElement, ev: HTMLBodyElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLBodyElement, ev: HTMLBodyElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLBodyElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLBodyElement;

  /**
   * Construct an instance with `new HTMLBodyElement()`.
   *
   * The **`HTMLBodyElement`** interface provides special properties (beyond those inherited from the regular HTMLElement interface) for manipulating <body> elements.
   */
  constructor();
}
