/**
 * The **`Sanitizer`** interface of the HTML Sanitizer API defines a configuration object that specifies what elements, attributes and comments are allowed or should be removed when inserting strings of HTML into an Element or ShadowRoot, or when parsing an HTML string into a Document.
 */
declare class Sanitizer {

  /**
   * The **`allowAttribute()`** method of the Sanitizer interface sets an attribute to be allowed on all elements when the sanitizer is used.
   */
  allowAttribute(attribute: SanitizerAttribute): boolean;

  /**
   * The **`allowElement()`** method of the Sanitizer interface sets that the specified element is allowed in the output when the sanitizer is used.
   */
  allowElement(element: SanitizerElementWithAttributes): boolean;

  /**
   * The **`get()`** method of the Sanitizer interface returns a SanitizerConfig dictionary instance that represents the current Sanitizer configuration.
   */
  get(): SanitizerConfig;

  /**
   * The **`removeAttribute()`** method of the Sanitizer interface sets an attribute to be removed from all elements when the sanitizer is used.
   */
  removeAttribute(attribute: SanitizerAttribute): boolean;

  /**
   * The **`removeElement()`** method of the Sanitizer interface sets the specified element be removed from the output when the sanitizer is used.
   */
  removeElement(element: SanitizerElement): boolean;

  /**
   * The **`removeUnsafe()`** method of the Sanitizer interface configures the sanitizer configuration so that it will remove all elements, attributes, and event handler content attributes that are considered XSS-unsafe by the browser.
   */
  removeUnsafe(): boolean;

  /**
   * The **`replaceElementWithChildren()`** method of the Sanitizer interface sets an element to be replaced by its child HTML elements when the sanitizer is used. This is primarily used for stripping styles from text.
   */
  replaceElementWithChildren(element: SanitizerElement): boolean;

  /**
   * The **`setComments()`** method of the Sanitizer interface sets whether comments will be allowed or removed by the sanitizer.
   */
  setComments(allow: boolean): boolean;

  /**
   * The **`setDataAttributes()`** method of the Sanitizer interface sets whether all data-* attributes will be allowed by the sanitizer, or if they must be individually specified.
   */
  setDataAttributes(allow: boolean): boolean;

  /**
   * Prototype shared by instances of `Sanitizer`. Use it to inspect the instance API.
   */
  static prototype: Sanitizer;

  /**
   * Construct an instance with `new Sanitizer(configuration)`.
   *
   * The **`Sanitizer`** interface of the HTML Sanitizer API defines a configuration object that specifies what elements, attributes and comments are allowed or should be removed when inserting strings of HTML into an Element or ShadowRoot, or when parsing an HTML string into a Document.
   */
  constructor(configuration?: SanitizerConfig | SanitizerPresets);
}
