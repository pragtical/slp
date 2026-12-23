/**
 * The **`HTMLObjectElement`** interface provides special properties and methods (beyond those on the HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of <object> element, representing external resources.
 */
declare class HTMLObjectElement extends HTMLElement {

  /**
   * Reflects the `align` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  align: string;

  /**
   * Reflects the `archive` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  archive: string;

  /**
   * Reflects the `border` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  border: string;

  /**
   * Reflects the `code` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  code: string;

  /**
   * Reflects the `codebase` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  codeBase: string;

  /**
   * Reflects the `codetype` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  codeType: string;

  /**
   * The **`contentDocument`** read-only property of the HTMLObjectElement interface Returns a Document representing the active document of the object element's nested browsing context, if any; otherwise null.
   */
  contentDocument: Document | null;

  /**
   * The **`contentWindow`** read-only property of the HTMLObjectElement interface returns a WindowProxy representing the window proxy of the object element's nested browsing context, if any; otherwise null.
   */
  contentWindow: WindowProxy | null;

  /**
   * The **`data`** property of the HTMLObjectElement interface returns a string that reflects the data HTML attribute, specifying the address of a resource's data.
   */
  data: string;

  /**
   * Reflects the `declare` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  declare: boolean;

  /**
   * The **`form`** read-only property of the HTMLObjectElement interface returns an HTMLFormElement object that owns this <object>, or null if this object element is not owned by any form.
   */
  form: HTMLFormElement | null;

  /**
   * The **`height`** property of the HTMLObjectElement interface Returns a string that reflects the height HTML attribute, specifying the displayed height of the resource in CSS pixels.
   */
  height: string;

  /**
   * Reflects the `hspace` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  hspace: number;

  /**
   * The **`name`** property of the HTMLObjectElement interface returns a string that reflects the name HTML attribute, specifying the name of the browsing context.
   */
  name: string;

  /**
   * Reflects the `standby` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  standby: string;

  /**
   * The **`type`** property of the HTMLObjectElement interface returns a string that reflects the type HTML attribute, specifying the MIME type of the resource.
   */
  type: string;

  /**
   * The **`useMap`** property of the HTMLObjectElement interface returns a string that reflects the usemap HTML attribute, specifying a <map> element to use.
   */
  useMap: string;

  /**
   * The **`validationMessage`** read-only property of the HTMLObjectElement interface returns a string representing a localized message that describes the validation constraints that the control does not satisfy (if any). This is the empty string if the control is not a candidate for constraint validation (willValidate is false), or it satisfies its constraints.
   */
  validationMessage: string;

  /**
   * The **`validity`** read-only property of the HTMLObjectElement interface returns a ValidityState object that represents the validity states this element is in. Although <object> elements are never candidates for constraint validation, the validity state may still be invalid if a custom validity message has been set.
   */
  validity: ValidityState;

  /**
   * Reflects the `vspace` setting for the legacy `<object>` element. Prefer modern HTML and CSS for new documents.
   */
  vspace: number;

  /**
   * The **`width`** property of the HTMLObjectElement interface returns a string that reflects the width HTML attribute, specifying the displayed width of the resource in CSS pixels.
   */
  width: string;

  /**
   * The **`willValidate`** read-only property of the HTMLObjectElement interface returns false, because <object> elements are not candidates for constraint validation.
   */
  willValidate: boolean;

  /**
   * The **`checkValidity()`** method of the HTMLObjectElement interface checks if the element is valid, but always returns true because <object> elements are never candidates for constraint validation.
   */
  checkValidity(): boolean;

  /**
   * The **`getSVGDocument()`** method of the HTMLObjectElement interface returns the Document object of the embedded SVG.
   */
  getSVGDocument(): Document | null;

  /**
   * The **`reportValidity()`** method of the HTMLObjectElement interface performs the same validity checking steps as the checkValidity() method. It always returns true because <object> elements are never candidates for constraint validation.
   */
  reportValidity(): boolean;

  /**
   * The **`setCustomValidity()`** method of the HTMLObjectElement interface sets a custom validity message for the element.
   */
  setCustomValidity(error: string): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLObjectElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLObjectElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLObjectElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLObjectElement;

  /**
   * Construct an instance with `new HTMLObjectElement()`.
   *
   * The **`HTMLObjectElement`** interface provides special properties and methods (beyond those on the HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of <object> element, representing external resources.
   */
  constructor();
}
