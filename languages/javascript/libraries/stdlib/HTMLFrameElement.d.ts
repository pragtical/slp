/**
 * Extends `HTMLElement` with HTML frame element behavior. Members include `contentDocument`, `contentWindow`, `frameBorder` and `longDesc`.
 */
declare class HTMLFrameElement extends HTMLElement {

  /**
   * Reflects the `contentdocument` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  contentDocument: Document | null;

  /**
   * Reflects the `contentwindow` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  contentWindow: WindowProxy | null;

  /**
   * Reflects the `frameborder` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  frameBorder: string;

  /**
   * Reflects the `longdesc` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  longDesc: string;

  /**
   * Reflects the `marginheight` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  marginHeight: string;

  /**
   * Reflects the `marginwidth` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  marginWidth: string;

  /**
   * Reflects the `name` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  name: string;

  /**
   * Reflects the `noresize` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  noResize: boolean;

  /**
   * Reflects the `scrolling` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  scrolling: string;

  /**
   * Reflects the `src` setting for the legacy `<frame>` element. Prefer modern HTML and CSS for new documents.
   */
  src: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLFrameElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLFrameElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLFrameElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLFrameElement;

  /**
   * Construct an instance with `new HTMLFrameElement()`.
   */
  constructor();
}
