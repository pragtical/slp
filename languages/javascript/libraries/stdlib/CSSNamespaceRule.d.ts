/**
 * The **`CSSNamespaceRule`** interface describes an object representing a single CSS
 */
declare class CSSNamespaceRule extends CSSRule {

  /**
   * The read-only **`namespaceURI`** property of the CSSNamespaceRule returns a string containing the text of the URI of the given namespace.
   */
  namespaceURI: string;

  /**
   * The read-only **`prefix`** property of the CSSNamespaceRule returns a string with the name of the prefix associated to this namespace. If there is no such prefix, it returns an empty string.
   */
  prefix: string;

  /**
   * Prototype shared by instances of `CSSNamespaceRule`. Use it to inspect the instance API.
   */
  static prototype: CSSNamespaceRule;

  /**
   * Construct an instance with `new CSSNamespaceRule()`.
   *
   * The **`CSSNamespaceRule`** interface describes an object representing a single CSS
   */
  constructor();
}
