/**
 * The **`HTMLIFrameElement`** interface provides special properties and methods (beyond those of the HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of inline frame elements.
 */
declare class HTMLIFrameElement extends HTMLElement {

  /**
   * Reflects the `align` setting for the legacy `<iframe>` element. Prefer modern HTML and CSS for new documents.
   */
  align: string;

  /**
   * The **`allow`** property of the HTMLIFrameElement interface indicates the Permissions Policy specified for this <iframe> element. The policy defines what features are available to the <iframe> element (for example, access to the microphone, camera, battery, web-share, etc.) based on the origin of the request.
   */
  allow: string;

  /**
   * The **`allowFullscreen`** property of the HTMLIFrameElement interface is a boolean value that reflects the allowfullscreen attribute of the <iframe> element, indicating whether to allow the iframe's contents to use requestFullscreen().
   */
  allowFullscreen: boolean;

  /**
   * If the iframe and the iframe's parent document are Same Origin, returns a Document (that is, the active document in the inline frame's nested browsing context), else returns null.
   */
  contentDocument: Document | null;

  /**
   * The **`contentWindow`** property returns the Window object of an HTMLIFrameElement.
   */
  contentWindow: WindowProxy | null;

  /**
   * Reflects the `frameborder` setting for the legacy `<iframe>` element. Prefer modern HTML and CSS for new documents.
   */
  frameBorder: string;

  /**
   * The **`height`** property of the HTMLIFrameElement interface returns a string that reflects the height attribute of the <iframe> element, indicating the height of the frame in CSS pixels.
   */
  height: string;

  /**
   * The **`loading`** property of the HTMLIFrameElement interface is a string that provides a hint to the user agent indicating whether the iframe should be loaded immediately on page load, or only when it is needed.
   */
  loading: "eager" | "lazy";

  /**
   * Reflects the `longdesc` setting for the legacy `<iframe>` element. Prefer modern HTML and CSS for new documents.
   */
  longDesc: string;

  /**
   * Reflects the `marginheight` setting for the legacy `<iframe>` element. Prefer modern HTML and CSS for new documents.
   */
  marginHeight: string;

  /**
   * Reflects the `marginwidth` setting for the legacy `<iframe>` element. Prefer modern HTML and CSS for new documents.
   */
  marginWidth: string;

  /**
   * The **`name`** property of the HTMLIFrameElement interface is a string value that reflects the name attribute of the <iframe> element, indicating the specific name of the <iframe> element.
   */
  name: string;

  /**
   * The **`HTMLIFrameElement.referrerPolicy`** property reflects the HTML referrerpolicy attribute of the <iframe> element defining which referrer is sent when fetching the resource.
   */
  referrerPolicy: ReferrerPolicy;

  /**
   * The read-only **`sandbox`** property of the HTMLIFrameElement returns a live DOMTokenList object indicating extra restrictions on the behavior of the nested content. It reflects the <iframe> element's sandbox content attribute.
   */
  sandbox: DOMTokenList;

  /**
   * Reflects the `scrolling` setting for the legacy `<iframe>` element. Prefer modern HTML and CSS for new documents.
   */
  scrolling: string;

  /**
   * The **`HTMLIFrameElement.src`** A string that reflects the src HTML attribute, containing the address of the content to be embedded.
   */
  src: string;

  /**
   * The **`srcdoc`** property of the HTMLIFrameElement interface gets or sets the inline HTML markup of the frame's document.
   */
  srcdoc: string;

  /**
   * The **`width`** property of the HTMLIFrameElement interface returns a string that reflects the width attribute of the <iframe> element, indicating the width of the frame in CSS pixels.
   */
  width: string;

  /**
   * The **`getSVGDocument()`** method of the HTMLIFrameElement interface returns the Document object of the embedded SVG.
   */
  getSVGDocument(): Document | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLIFrameElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLIFrameElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLIFrameElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLIFrameElement;

  /**
   * Construct an instance with `new HTMLIFrameElement()`.
   *
   * The **`HTMLIFrameElement`** interface provides special properties and methods (beyond those of the HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of inline frame elements.
   */
  constructor();
}
