/**
 * The **`DOMImplementation`** interface represents an object providing methods which are not dependent on any particular document. Such an object is returned by the Document.implementation property.
 */
declare class DOMImplementation {

  /**
   * The **`DOMImplementation.createDocument()`** method creates and returns an XMLDocument.
   */
  createDocument(namespace: string | null, qualifiedName: string | null, doctype?: DocumentType | null): XMLDocument;

  /**
   * The **`DOMImplementation.createDocumentType()`** method returns a DocumentType object which can either be used with DOMImplementation.createDocument upon document creation or can be put into the document via methods like Node.insertBefore() or Node.replaceChild().
   */
  createDocumentType(name: string, publicId: string, systemId: string): DocumentType;

  /**
   * The **`DOMImplementation.createHTMLDocument()`** method creates a new HTML Document.
   */
  createHTMLDocument(title?: string): Document;

  /**
   * The **`DOMImplementation.hasFeature()`** method returns a boolean flag indicating if a given feature is supported. It is deprecated and modern browsers return true in all cases.
   */
  hasFeature(...args: any[]): true;

  /**
   * Prototype shared by instances of `DOMImplementation`. Use it to inspect the instance API.
   */
  static prototype: DOMImplementation;

  /**
   * Construct an instance with `new DOMImplementation()`.
   *
   * The **`DOMImplementation`** interface represents an object providing methods which are not dependent on any particular document. Such an object is returned by the Document.implementation property.
   */
  constructor();
}
