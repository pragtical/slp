/**
 * The **`SVGStyleElement`** interface corresponds to the SVG <style> element.
 */
declare class SVGStyleElement extends SVGElement,LinkStyle {

  /**
   * The **`SVGStyleElement.disabled`** property can be used to get and set whether the stylesheet is disabled (true) or not (false).
   */
  disabled: boolean;

  /**
   * The **`SVGStyleElement.media`** property is a media query string corresponding to the media attribute of the given SVG style element.
   */
  media: string;

  /**
   * The **`SVGStyleElement.title`** property is a string corresponding to the title attribute of the given SVG style element. It may be used to select between alternate style sheets.
   */
  title: string;

  /**
   * The **`SVGStyleElement.type`** property returns the type of the current style. The value reflects the associated SVG <style> element's type attribute.
   */
  type: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGStyleElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGStyleElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGStyleElement`. Use it to inspect the instance API.
   */
  static prototype: SVGStyleElement;

  /**
   * Construct an instance with `new SVGStyleElement()`.
   *
   * The **`SVGStyleElement`** interface corresponds to the SVG <style> element.
   */
  constructor();
}
