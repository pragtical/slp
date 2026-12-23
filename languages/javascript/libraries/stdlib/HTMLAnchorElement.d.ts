/**
 * The **`HTMLAnchorElement`** interface represents hyperlink elements and provides special properties and methods (beyond those of the regular HTMLElement object interface that they inherit from) for manipulating the layout and presentation of such elements. This interface corresponds to <a> element; not to be confused with <link>, which is represented by HTMLLinkElement.
 */
declare class HTMLAnchorElement extends HTMLElement,HTMLHyperlinkElementUtils {

  /**
   * Reflects the `charset` setting for the legacy `<anchor>` element. Prefer modern HTML and CSS for new documents.
   */
  charset: string;

  /**
   * Reflects the `coords` setting for the legacy `<anchor>` element. Prefer modern HTML and CSS for new documents.
   */
  coords: string;

  /**
   * The **`HTMLAnchorElement.download`** property is a string indicating that the linked resource is intended to be downloaded rather than displayed in the browser. The value, if any, specifies the default file name for use in labeling the resource in a local file system. If the name is not a valid file name in the underlying OS, the browser will adjust it.
   */
  download: string;

  /**
   * The **`hreflang`** property of the HTMLAnchorElement interface is a string that is the language of the linked resource.
   */
  hreflang: string;

  /**
   * Reflects the `name` setting for the legacy `<anchor>` element. Prefer modern HTML and CSS for new documents.
   */
  name: string;

  /**
   * The **`ping`** property of the HTMLAnchorElement interface is a space-separated list of URLs. When the link is followed, the browser will send POST requests with the body PING to the URLs.
   */
  ping: string;

  /**
   * The **`HTMLAnchorElement.referrerPolicy`** property reflect the HTML referrerpolicy attribute of the <a> element defining which referrer is sent when fetching the resource.
   */
  referrerPolicy: string;

  /**
   * The **`HTMLAnchorElement.rel`** property reflects the rel attribute. It is a string containing a space-separated list of link types indicating the relationship between the resource represented by the <a> element and the current document.
   */
  rel: string;

  /**
   * The read-only **`relList`** property of the HTMLAnchorElement returns a live DOMTokenList object containing the set of link types indicating the relationship between the resource represented by the <a> element and the current document. It reflects the <a> element's rel content attribute.
   */
  relList: DOMTokenList;

  /**
   * Reflects the `rev` setting for the legacy `<anchor>` element. Prefer modern HTML and CSS for new documents.
   */
  rev: string;

  /**
   * Reflects the `shape` setting for the legacy `<anchor>` element. Prefer modern HTML and CSS for new documents.
   */
  shape: string;

  /**
   * The **`target`** property of the HTMLAnchorElement interface is a string that indicates where to display the linked resource.
   */
  target: string;

  /**
   * The **`text`** property of the HTMLAnchorElement represents the text inside the element. This property represents the same information as Node.textContent.
   */
  text: string;

  /**
   * The **`type`** property of the HTMLAnchorElement interface is a string that indicates the MIME type of the linked resource.
   */
  type: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLAnchorElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLAnchorElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLAnchorElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLAnchorElement;

  /**
   * Construct an instance with `new HTMLAnchorElement()`.
   *
   * The **`HTMLAnchorElement`** interface represents hyperlink elements and provides special properties and methods (beyond those of the regular HTMLElement object interface that they inherit from) for manipulating the layout and presentation of such elements. This interface corresponds to <a> element; not to be confused with <link>, which is represented by HTMLLinkElement.
   */
  constructor();
}
