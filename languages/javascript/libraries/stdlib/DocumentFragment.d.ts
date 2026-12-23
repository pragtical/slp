/**
 * The **`DocumentFragment`** interface represents a minimal document object that has no parent.
 */
declare class DocumentFragment extends Node,NonElementParentNode,ParentNode {

  /**
   * Required owner document for `DocumentFragment`. Returned by `document.createDocumentFragment()` and `XSLTProcessor.transformToFragment()`.
   */
  ownerDocument: Document;

  /**
   * The **`getElementById()`** method of the DocumentFragment returns an Element object representing the element whose id property matches the specified string. Since element IDs are required to be unique if specified, they're a useful way to get access to a specific element quickly.
   */
  getElementById(elementId: string): HTMLElement | null;

  /**
   * The `textContent` property of the `Node` interface represents the text content of the node and its descendants.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/textContent)
   */
  textContent: string;

  /**
   * Prototype shared by instances of `DocumentFragment`. Use it to inspect the instance API.
   */
  static prototype: DocumentFragment;

  /**
   * Construct an instance with `new DocumentFragment()`.
   *
   * The **`DocumentFragment`** interface represents a minimal document object that has no parent.
   */
  constructor();
}
