/**
 * The **`ElementInternals`** interface of the Document Object Model gives web developers a way to allow custom elements to fully participate in HTML forms. It provides utilities for working with these elements in the same way you would work with any standard HTML form element, and also exposes the Accessibility Object Model to the element.
 */
declare class ElementInternals extends ARIAMixin {

  /**
   * The **`form`** read-only property of the ElementInternals interface returns the HTMLFormElement associated with this element.
   */
  form: HTMLFormElement | null;

  /**
   * The **`labels`** read-only property of the ElementInternals interface returns the labels associated with the element.
   */
  labels: NodeList;

  /**
   * The **`shadowRoot`** read-only property of the ElementInternals interface returns the ShadowRoot for this element.
   */
  shadowRoot: ShadowRoot | null;

  /**
   * The **`states`** read-only property of the ElementInternals interface returns a CustomStateSet representing the possible states of the custom element.
   */
  states: CustomStateSet;

  /**
   * The **`validationMessage`** read-only property of the ElementInternals interface returns the validation message for the element.
   */
  validationMessage: string;

  /**
   * The **`validity`** read-only property of the ElementInternals interface returns a ValidityState object which represents the different validity states the element can be in, with respect to constraint validation.
   */
  validity: ValidityState;

  /**
   * The **`willValidate`** read-only property of the ElementInternals interface returns true if the element is a submittable element that is a candidate for constraint validation.
   */
  willValidate: boolean;

  /**
   * The **`checkValidity()`** method of the ElementInternals interface checks if the element meets any constraint validation rules applied to it.
   */
  checkValidity(): boolean;

  /**
   * The **`reportValidity()`** method of the ElementInternals interface checks if the element meets any constraint validation rules applied to it.
   */
  reportValidity(): boolean;

  /**
   * The **`setFormValue()`** method of the ElementInternals interface sets the element's submission value and state, communicating these to the user agent.
   */
  setFormValue(value: File | string | FormData | null, state?: File | string | FormData | null): void;

  /**
   * The **`setValidity()`** method of the ElementInternals interface sets the validity of the element.
   */
  setValidity(flags?: ValidityStateFlags, message?: string, anchor?: HTMLElement): void;

  /**
   * Prototype shared by instances of `ElementInternals`. Use it to inspect the instance API.
   */
  static prototype: ElementInternals;

  /**
   * Construct an instance with `new ElementInternals()`.
   *
   * The **`ElementInternals`** interface of the Document Object Model gives web developers a way to allow custom elements to fully participate in HTML forms. It provides utilities for working with these elements in the same way you would work with any standard HTML form element, and also exposes the Accessibility Object Model to the element.
   */
  constructor();
}
