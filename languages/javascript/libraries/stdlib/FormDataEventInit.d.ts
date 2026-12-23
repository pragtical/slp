/**
 * Pass an options object to `new FormDataEvent()`. Include `formData`.
 */
declare class FormDataEventInit extends EventInit {

  /**
   * A `FormData` object to pre-populate the `FormDataEvent` with.
   */
  formData: FormData;
}
