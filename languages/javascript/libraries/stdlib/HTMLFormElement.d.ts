/**
 * The **`HTMLFormElement`** interface represents a <form> element in the DOM. It allows access to—and, in some cases, modification of—aspects of the form, as well as access to its component elements.
 */
declare class HTMLFormElement extends HTMLElement {

  /**
   * The **`HTMLFormElement.acceptCharset`** property represents the character encoding for the given <form> element.
   */
  acceptCharset: string;

  /**
   * The **`HTMLFormElement.action`** property represents the action of the <form> element.
   */
  action: string;

  /**
   * The **`autocomplete`** property of the HTMLFormElement interface indicates whether the value of the form's controls can be automatically completed by the browser. It reflects the <form> element's autocomplete attribute.
   */
  autocomplete: AutoFillBase;

  /**
   * The **`elements`** property of the HTMLFormElement interface returns an HTMLFormControlsCollection listing all the listed form controls associated with the <form> element.
   */
  elements: HTMLFormControlsCollection;

  /**
   * The **`HTMLFormElement.encoding`** property is an alternative name for the enctype element on the DOM HTMLFormElement object.
   */
  encoding: string;

  /**
   * The **`HTMLFormElement.enctype`** property is the MIME type of content that is used to submit the form to the server. Possible values are:
   */
  enctype: string;

  /**
   * The **`HTMLFormElement.length`** read-only property returns the number of controls in the <form> element.
   */
  length: number;

  /**
   * The **`HTMLFormElement.method`** property represents the HTTP method used to submit the <form>.
   */
  method: string;

  /**
   * The **`HTMLFormElement.name`** property represents the name of the current <form> element as a string.
   */
  name: string;

  /**
   * The **`noValidate`** property of the HTMLFormElement interface is a boolean value indicating if the <form> will bypass constraint validation when submitted. It reflects the <form> element's novalidate attribute; if the attribute present, the value is true.
   */
  noValidate: boolean;

  /**
   * The **`rel`** property of the HTMLFormElement interface reflects the rel attribute. It is a string containing what kinds of links the HTML <form> element creates, as a space-separated list of enumerated values.
   */
  rel: string;

  /**
   * The read-only **`relList`** property of the HTMLFormElement returns a live DOMTokenList object containing the set of link types indicating the relationship between the resource represented by the <form> element and the current document. It reflects the <form> element's rel content attribute.
   */
  relList: DOMTokenList;

  /**
   * The **`target`** property of the HTMLFormElement interface represents the target of the form's action (i.e., the frame in which to render its output).
   */
  target: string;

  /**
   * The **`checkValidity()`** method of the HTMLFormElement interface returns a boolean value which indicates if all associated controls meet any constraint validation rules applied to them. The method also fires an invalid event on each invalid element, but not on the form element itself. Because there's no default browser behavior for checkValidity(), canceling this invalid event has no effect.
   */
  checkValidity(): boolean;

  /**
   * The **`reportValidity()`** method of the HTMLFormElement interface performs the same validity checking steps as the checkValidity() method. In addition, for each invalid event that was fired and not canceled, the browser displays the problem to the user.
   */
  reportValidity(): boolean;

  /**
   * The HTMLFormElement method **`requestSubmit()`** requests that the form be submitted using a specific submit button.
   */
  requestSubmit(submitter?: HTMLElement | null): void;

  /**
   * The **`HTMLFormElement.reset()`** method restores a form element's default values. This method does the same thing as clicking the form's <input type="reset"> control.
   */
  reset(): void;

  /**
   * The **`HTMLFormElement.submit()`** method submits a given <form>.
   */
  submit(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLFormElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLFormElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLFormElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLFormElement;

  /**
   * Construct an instance with `new HTMLFormElement()`.
   *
   * The **`HTMLFormElement`** interface represents a <form> element in the DOM. It allows access to—and, in some cases, modification of—aspects of the form, as well as access to its component elements.
   */
  constructor();
}
