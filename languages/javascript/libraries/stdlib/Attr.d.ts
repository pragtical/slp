/**
 * The **`Attr`** interface represents one of an element's attributes as an object. In most situations, you will directly retrieve the attribute value as a string (e.g., Element.getAttribute()), but some cases may require interacting with Attr instances (e.g., Element.getAttributeNode()).
 */
declare class Attr extends Node {

  /**
   * The read-only **`localName`** property of the Attr interface returns the local part of the qualified name of an attribute, that is the name of the attribute, stripped from any namespace in front of it. For example, if the qualified name is xml:lang, the returned local name is lang, if the element supports that namespace.
   */
  localName: string;

  /**
   * The read-only **`name`** property of the Attr interface returns the qualified name of an attribute, that is the name of the attribute, with the namespace prefix, if any, in front of it. For example, if the local name is lang and the namespace prefix is xml, the returned qualified name is xml:lang.
   */
  name: string;

  /**
   * The read-only **`namespaceURI`** property of the Attr interface returns the namespace URI of the attribute, or null if the element is not in a namespace.
   */
  namespaceURI: string | null;

  /**
   * Required owner document for `Attr`. Pass to `Element.removeAttributeNode()` and `Element.setAttributeNode()`.
   */
  ownerDocument: Document;

  /**
   * The read-only **`ownerElement`** property of the Attr interface returns the Element the attribute belongs to.
   */
  ownerElement: Element | null;

  /**
   * The read-only **`prefix`** property of the Attr returns the namespace prefix of the attribute, or null if no prefix is specified.
   */
  prefix: string | null;

  /**
   * The read-only **`specified`** property of the Attr interface always returns true.
   */
  specified: boolean;

  /**
   * The **`value`** property of the Attr interface contains the value of the attribute.
   */
  value: string;

  /**
   * The `textContent` property of the `Node` interface represents the text content of the node and its descendants.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/textContent)
   */
  textContent: string;

  /**
   * Prototype shared by instances of `Attr`. Use it to inspect the instance API.
   */
  static prototype: Attr;

  /**
   * Construct an instance with `new Attr()`.
   *
   * The **`Attr`** interface represents one of an element's attributes as an object. In most situations, you will directly retrieve the attribute value as a string (e.g., Element.getAttribute()), but some cases may require interacting with Attr instances (e.g., Element.getAttributeNode()).
   */
  constructor();
}
