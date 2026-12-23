/**
 * The **`XMLSerializer`** interface provides the serializeToString() method to construct an XML string representing a DOM tree.
 */
declare class XMLSerializer {

  /**
   * The XMLSerializer method **`serializeToString()`** constructs a string representing the specified DOM tree in XML form.
   */
  serializeToString(root: Node): string;

  /**
   * Prototype shared by instances of `XMLSerializer`. Use it to inspect the instance API.
   */
  static prototype: XMLSerializer;

  /**
   * Construct an instance with `new XMLSerializer()`.
   *
   * The **`XMLSerializer`** interface provides the serializeToString() method to construct an XML string representing a DOM tree.
   */
  constructor();
}
