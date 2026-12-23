/**
 * Options for element creation. Pass to `document.createElement()` and `document.createElementNS()`. Supported fields include `customElementRegistry` and `is`.
 */
declare class ElementCreationOptions {

  /**
   * A `CustomElementRegistry` that sets the Scoped custom element registry of a custom element.
   */
  customElementRegistry: CustomElementRegistry | null;

  /**
   * A string defining the tag name for a custom element previously defined using `customElements.define()`.
   */
  is: string;
}
