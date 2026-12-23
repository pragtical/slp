/**
 * Non document type child node interface. Members include `nextElementSibling` and `previousElementSibling`.
 */
declare class NonDocumentTypeChildNode {

  /**
   * Returns the first following sibling that is an element, and null otherwise.
   */
  nextElementSibling: Element | null;

  /**
   * Returns the first preceding sibling that is an element, and null otherwise.
   */
  previousElementSibling: Element | null;
}
