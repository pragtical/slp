/**
 * **`NodeList`** objects are collections of nodes, usually returned by properties such as Node.childNodes and methods such as document.querySelectorAll().
 */
declare class NodeList {

  /**
   * The **`NodeList.length`** property returns the number of items in a NodeList.
   */
  length: number;

  /**
   * Returns a node from a NodeList by index. This method doesn't throw exceptions as long as you provide arguments. A value of null is returned if the index is out of range, and a TypeError is thrown if no argument is provided.
   */
  item(index: number): Node | null;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: Node, key: number, parent: NodeList) => void, thisArg?: any): void;

  /**
   * Returns an array of key, value pairs for every entry in the list.
   */
  entries(): ArrayIterator<[number, Node]>;

  /**
   * Returns an list of keys in the list.
   */
  keys(): ArrayIterator<number>;

  /**
   * Returns an list of values in the list.
   */
  values(): ArrayIterator<Node>;

  /**
   * Prototype shared by instances of `NodeList`. Use it to inspect the instance API.
   */
  static prototype: NodeList;

  /**
   * Construct an instance with `new NodeList()`.
   *
   * **`NodeList`** objects are collections of nodes, usually returned by properties such as Node.childNodes and methods such as document.querySelectorAll().
   */
  constructor();
}
