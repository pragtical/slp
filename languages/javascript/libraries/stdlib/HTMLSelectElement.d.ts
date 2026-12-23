/**
 * The **`HTMLSelectElement`** interface represents a <select> HTML Element. These elements also share all of the properties and methods of other HTML elements via the HTMLElement interface.
 */
declare class HTMLSelectElement extends HTMLElement {

  /**
   * The **`autocomplete`** property of the HTMLSelectElement interface indicates whether the value of the control can be automatically completed by the browser. It reflects the <select> element's autocomplete attribute.
   */
  autocomplete: AutoFill;

  /**
   * The **`HTMLSelectElement.disabled`** property is a boolean value that reflects the disabled HTML attribute, which indicates whether the control is disabled. If it is disabled, it does not accept clicks. A disabled element is unusable and un-clickable.
   */
  disabled: boolean;

  /**
   * The **`form`** read-only property of the HTMLSelectElement interface returns an HTMLFormElement object that owns this <select>, or null if this select is not owned by any form.
   */
  form: HTMLFormElement | null;

  /**
   * The **`HTMLSelectElement.labels`** read-only property returns a NodeList of the <label> elements associated with the <select> element.
   */
  labels: NodeListOf<HTMLLabelElement>;

  /**
   * The **`length`** property of the HTMLSelectElement interface specifies the number of <option> elements in the <select> element. It represents the number of nodes in the options collection. On setting, it acts as (HTMLOptionsCollection.length).
   */
  length: number;

  /**
   * The **`multiple`** property of the HTMLSelectElement interface specifies that the user may select more than one option from the list of options. It reflects the <select> element's multiple attribute.
   */
  multiple: boolean;

  /**
   * The **`name`** property of the HTMLSelectElement interface indicates the name of the <select> element. It reflects the element's name attribute.
   */
  name: string;

  /**
   * The **`HTMLSelectElement.options`** read-only property returns a HTMLOptionsCollection of the <option> elements contained by the <select> element.
   */
  options: HTMLOptionsCollection;

  /**
   * The **`required`** property of the HTMLSelectElement interface specifies that the user must select an option with a non-empty string value before submitting a form. It reflects the <select> element's required attribute.
   */
  required: boolean;

  /**
   * The **`selectedIndex`** property of the HTMLSelectElement interface is the numeric index of the first selected <option> element in a <select> element, if any, or −1 if no <option> is selected. Setting this property selects the option at that index and deselects all other options, while setting it to -1 deselects any currently selected options.
   */
  selectedIndex: number;

  /**
   * The read-only HTMLSelectElement property **`selectedOptions`** contains a list of the <option> elements contained within the <select> element that are currently selected. The list of selected options is an HTMLCollection object with one entry per currently selected option.
   */
  selectedOptions: HTMLCollectionOf<HTMLOptionElement>;

  /**
   * The **`size`** property of the HTMLSelectElement interface specifies the number of options, or rows, that should be visible at one time. It reflects the <select> element's size attribute. If omitted, the value is 0.
   */
  size: number;

  /**
   * The **`HTMLSelectElement.type`** read-only property returns the form control's type.
   */
  type: "select-one" | "select-multiple";

  /**
   * The **`validationMessage`** read-only property of the HTMLSelectElement interface returns a string representing a localized message that describes the validation constraints that the <select> control does not satisfy (if any). This is the empty string if the control is not a candidate for constraint validation (HTMLSelectElement.willValidate is false), or it satisfies its constraints.
   */
  validationMessage: string;

  /**
   * The **`validity`** read-only property of the HTMLSelectElement interface returns a ValidityState object that represents the validity states this element is in.
   */
  validity: ValidityState;

  /**
   * The **`HTMLSelectElement.value`** property contains the value of the first selected <option> element associated with this <select> element.
   */
  value: string;

  /**
   * The **`willValidate`** read-only property of the HTMLSelectElement interface indicates whether the <select> element is a candidate for constraint validation. It is false if any conditions bar it from constraint validation, such as when its disabled property is true.
   */
  willValidate: boolean;

  /**
   * The **`HTMLSelectElement.add()`** method adds an element to the collection of option elements for this select element.
   */
  add(element: HTMLOptionElement | HTMLOptGroupElement, before?: HTMLElement | number | null): void;

  /**
   * The **`checkValidity()`** method of the HTMLSelectElement interface returns a boolean value which indicates if the element meets any constraint validation rules applied to it. If false, the method also fires an invalid event on the element. Because there's no default browser behavior for checkValidity(), canceling this invalid event has no effect.
   */
  checkValidity(): boolean;

  /**
   * The **`HTMLSelectElement.item()`** method returns the Element corresponding to the HTMLOptionElement whose position in the options list corresponds to the index given in the parameter, or null if there are none.
   */
  item(index: number): HTMLOptionElement | null;

  /**
   * The **`HTMLSelectElement.namedItem()`** method returns the HTMLOptionElement corresponding to the HTMLOptionElement whose name or id match the specified name, or null if no option matches.
   */
  namedItem(name: string): HTMLOptionElement | null;

  /**
   * The **`HTMLSelectElement.remove()`** method removes the element at the specified index from the options collection for this select element.
   */
  remove(): void;

  /**
   * The `HTMLSelectElement.remove()` method removes the element at the specified index from the options collection for this select element.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/HTMLSelectElement/remove)
   */
  remove(index: number): void;

  /**
   * The **`reportValidity()`** method of the HTMLSelectElement interface performs the same validity checking steps as the checkValidity() method. In addition, if the invalid event is not canceled, the browser displays the problem to the user.
   */
  reportValidity(): boolean;

  /**
   * The **`HTMLSelectElement.setCustomValidity()`** method sets the custom validity message for the selection element to the specified message. Use the empty string to indicate that the element does not have a custom validity error.
   */
  setCustomValidity(error: string): void;

  /**
   * The **`HTMLSelectElement.showPicker()`** method displays the browser picker for a select element.
   */
  showPicker(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLSelectElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLSelectElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLSelectElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLSelectElement;

  /**
   * Construct an instance with `new HTMLSelectElement()`.
   *
   * The **`HTMLSelectElement`** interface represents a <select> HTML Element. These elements also share all of the properties and methods of other HTML elements via the HTMLElement interface.
   */
  constructor();
}
