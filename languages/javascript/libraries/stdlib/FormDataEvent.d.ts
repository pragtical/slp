/**
 * The **`FormDataEvent`** interface represents a formdata event — such an event is fired on an HTMLFormElement object after the entry list representing the form's data is constructed. This happens when the form is submitted, but can also be triggered by the invocation of a FormData() constructor.
 */
declare class FormDataEvent extends Event {

  /**
   * The **`formData`** read-only property of the FormDataEvent interface contains the FormData object representing the data contained in the form when the event was fired.
   */
  formData: FormData;

  /**
   * Prototype shared by instances of `FormDataEvent`. Use it to inspect the instance API.
   */
  static prototype: FormDataEvent;

  /**
   * Construct an instance with `new FormDataEvent(type, eventInitDict)`.
   *
   * The **`FormDataEvent`** interface represents a formdata event — such an event is fired on an HTMLFormElement object after the entry list representing the form's data is constructed. This happens when the form is submitted, but can also be triggered by the invocation of a FormData() constructor.
   */
  constructor(type: string, eventInitDict: FormDataEventInit);
}
