/**
 * The **`HTMLEmbedElement`** interface provides special properties (beyond the regular HTMLElement interface it also has available to it by inheritance) for manipulating <embed> elements.
 */
declare class HTMLEmbedElement extends HTMLElement {

  /**
   * Reflects the `align` setting for the legacy `<embed>` element. Prefer modern HTML and CSS for new documents.
   */
  align: string;

  /**
   * The **`height`** property of the HTMLEmbedElement interface returns a string that reflects the height attribute of the <embed> element, indicating the displayed height of the resource in CSS pixels.
   */
  height: string;

  /**
   * Reflects the `name` setting for the legacy `<embed>` element. Prefer modern HTML and CSS for new documents.
   */
  name: string;

  /**
   * The **`src`** property of the HTMLEmbedElement interface returns a string that indicates the URL of the resource being embedded.
   */
  src: string;

  /**
   * The **`type`** property of the HTMLEmbedElement interface returns a string that reflects the type attribute of the <embed> element, indicating the MIME type of the resource. It reflects the <embed> element's type attribute
   */
  type: string;

  /**
   * The **`width`** property of the HTMLEmbedElement interface returns a string that reflects the width attribute of the <embed> element, indicating the displayed width of the resource in CSS pixels.
   */
  width: string;

  /**
   * The **`getSVGDocument()`** method of the HTMLEmbedElement interface returns the Document object of the embedded SVG.
   */
  getSVGDocument(): Document | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLEmbedElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLEmbedElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLEmbedElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLEmbedElement;

  /**
   * Construct an instance with `new HTMLEmbedElement()`.
   *
   * The **`HTMLEmbedElement`** interface provides special properties (beyond the regular HTMLElement interface it also has available to it by inheritance) for manipulating <embed> elements.
   */
  constructor();
}
