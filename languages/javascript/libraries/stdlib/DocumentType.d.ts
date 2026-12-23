/**
 * The **`DocumentType`** interface represents a Node containing a doctype.
 */
declare class DocumentType extends Node,ChildNode {

  /**
   * The read-only **`name`** property of the DocumentType returns the type of the document.
   */
  name: string;

  /**
   * Required owner document for `DocumentType`. Pass to `DOMImplementation.createDocument()`.
   */
  ownerDocument: Document;

  /**
   * The read-only **`publicId`** property of the DocumentType returns a formal identifier of the document.
   */
  publicId: string;

  /**
   * The read-only **`systemId`** property of the DocumentType returns the URL of the associated DTD.
   */
  systemId: string;

  /**
   * The `textContent` property of the `Node` interface represents the text content of the node and its descendants.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/textContent)
   */
  textContent: null;

  /**
   * Prototype shared by instances of `DocumentType`. Use it to inspect the instance API.
   */
  static prototype: DocumentType;

  /**
   * Construct an instance with `new DocumentType()`.
   *
   * The **`DocumentType`** interface represents a Node containing a doctype.
   */
  constructor();
}
