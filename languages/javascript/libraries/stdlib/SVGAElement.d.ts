/**
 * The **`SVGAElement`** interface provides access to the properties of an <a> element, as well as methods to manipulate them.
 */
declare class SVGAElement extends SVGGraphicsElement,SVGURIReference {

  /**
   * The **`download`** property of the SVGAElement interface returns a string indicating that the browser should treat the linked URL as a download.
   */
  download: string;

  /**
   * The **`hreflang`** property of the SVGAElement interface returns a string indicating the language of the linked resource.
   */
  hreflang: string;

  /**
   * The **`ping`** property of the SVGAElement interface returns a string that reflects the ping attribute, containing a space-separated list of URLs to which, when the hyperlink is followed, POST requests with the body PING will be sent by the browser (in the background). Typically used for tracking.
   */
  ping: string;

  /**
   * The `referrerPolicy` property of the `SVGAElement` interface returns a string specifying which referrer to send when fetching the URL.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/SVGAElement/referrerPolicy)
   */
  referrerPolicy: string;

  /**
   * The **`rel`** property of the SVGAElement returns a string reflecting the value of the rel attribute of the SVG <a> element.
   */
  rel: string;

  /**
   * The read-only **`relList`** property of the SVGAElement returns a live DOMTokenList reflecting the space-separated string <list-of-Link-Types> values of the rel attribute of the SVG <a> element.
   */
  relList: DOMTokenList;

  /**
   * The **`SVGAElement.target`** read-only property of SVGAElement returns an SVGAnimatedString object that specifies the portion of a target window, frame, pane into which a document is to be opened when a link is activated.
   */
  target: SVGAnimatedString;

  /**
   * The **`type`** property of the SVGAElement interface returns a string indicating the MIME type of the linked resource.
   */
  type: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGAElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGAElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGAElement`. Use it to inspect the instance API.
   */
  static prototype: SVGAElement;

  /**
   * Construct an instance with `new SVGAElement()`.
   *
   * The **`SVGAElement`** interface provides access to the properties of an <a> element, as well as methods to manipulate them.
   */
  constructor();
}
