/**
 * The **`HTMLLinkElement`** interface represents reference information for external resources and the relationship of those resources to a document and vice versa (corresponds to <link> element; not to be confused with <a>, which is represented by HTMLAnchorElement). This object inherits all of the properties and methods of the HTMLElement interface.
 */
declare class HTMLLinkElement extends HTMLElement,LinkStyle {

  /**
   * The **`as`** property of the HTMLLinkElement interface returns a string representing the type of content to be preloaded by a link element.
   */
  as: string;

  /**
   * The read-only **`blocking`** property of the HTMLLinkElement returns a live DOMTokenList object containing the operations that should be blocked on the fetching of an external resource. It reflects the <link> element's blocking content attribute.
   */
  blocking: DOMTokenList;

  /**
   * Reflects the `charset` setting for the legacy `<link>` element. Prefer modern HTML and CSS for new documents.
   */
  charset: string;

  /**
   * The **`crossOrigin`** property of the HTMLLinkElement interface specifies the Cross-Origin Resource Sharing (CORS) setting to use when retrieving the resource.
   */
  crossOrigin: string | null;

  /**
   * The **`disabled`** property of the HTMLLinkElement interface is a boolean value that represents whether the link is disabled. It only has an effect with style sheet links (rel property set to stylesheet).
   */
  disabled: boolean;

  /**
   * The **`fetchPriority`** property of the HTMLLinkElement interface represents a hint to the browser indicating how it should prioritize fetching a particular resource relative to other resources of the same type. It reflects the <link> element's fetchpriority content attribute.
   */
  fetchPriority: "high" | "low" | "auto";

  /**
   * The **`href`** property of the HTMLLinkElement interface contains a string that is the URL associated with the link.
   */
  href: string;

  /**
   * The **`hreflang`** property of the HTMLLinkElement interface is used to indicate the language and the geographical targeting of a page. This hint can be used by browsers to select the more appropriate page or to improve SEO.
   */
  hreflang: string;

  /**
   * The **`imageSizes`** property of the HTMLLinkElement interface indicates the size and conditions for the preloaded images defined by the imageSrcset property. It reflects the value of the <link> element's imagesizes attribute. This property can retrieve or set the imagesizes attribute value.
   */
  imageSizes: string;

  /**
   * The **`imageSrcset`** property of the HTMLLinkElement interface is a string which identifies one or more comma-separated image candidate strings. This property reflects the value of the <link> element's imagesrcset attribute. This property can retrieved or set the imagesrcset attribute value.
   */
  imageSrcset: string;

  /**
   * The **`integrity`** property of the HTMLLinkElement interface is a string containing inline metadata that a browser can use to verify that a fetched resource has been delivered without unexpected manipulation.
   */
  integrity: string;

  /**
   * The **`media`** property of the HTMLLinkElement interface is a string representing a list of one or more media formats to which the resource applies.
   */
  media: string;

  /**
   * The **`referrerPolicy`** property of the HTMLLinkElement interface reflects the HTML referrerpolicy attribute of the <link> element defining which referrer is sent when fetching the resource.
   */
  referrerPolicy: string;

  /**
   * The **`rel`** property of the HTMLLinkElement interface reflects the rel attribute. It is a string containing a space-separated list of link types indicating the relationship between the resource represented by the <link> element and the current document.
   */
  rel: string;

  /**
   * The read-only **`relList`** property of the HTMLLinkElement returns a live DOMTokenList object containing the set of link types indicating the relationship between the resource represented by the <link> element and the current document. It reflects the <link> element's rel content attribute.
   */
  relList: DOMTokenList;

  /**
   * Reflects the `rev` setting for the legacy `<link>` element. Prefer modern HTML and CSS for new documents.
   */
  rev: string;

  /**
   * The read-only **`sizes`** property of the HTMLLinkElement interface defines the sizes of the icons for visual media contained in the resource. It reflects the <link> element's sizes attribute, which takes a list of space-separated sizes, each in the format <width in pixels>x<height in pixels>, or the keyword any.
   */
  sizes: DOMTokenList;

  /**
   * Reflects the `target` setting for the legacy `<link>` element. Prefer modern HTML and CSS for new documents.
   */
  target: string;

  /**
   * The **`type`** property of the HTMLLinkElement interface is a string that reflects the MIME type of the linked resource.
   */
  type: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLLinkElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLLinkElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLLinkElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLLinkElement;

  /**
   * Construct an instance with `new HTMLLinkElement()`.
   *
   * The **`HTMLLinkElement`** interface represents reference information for external resources and the relationship of those resources to a document and vice versa (corresponds to <link> element; not to be confused with <a>, which is represented by HTMLAnchorElement). This object inherits all of the properties and methods of the HTMLElement interface.
   */
  constructor();
}
