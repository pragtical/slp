/**
 * Extends `NodeList` with node list of behavior. Returned by `document.getElementsByName()` and `ParentNode.querySelectorAll()`.
 */
declare class NodeListOf extends NodeList {

  /**
   * Item on `NodeListOf`. Returns `TNode`.
   */
  item(index: number): TNode;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: TNode, key: number, parent: NodeListOf<TNode>) => void, thisArg?: any): void;

  /**
   * Returns an array of key, value pairs for every entry in the list.
   */
  entries(): ArrayIterator<[number, TNode]>;

  /**
   * Returns an list of keys in the list.
   */
  keys(): ArrayIterator<number>;

  /**
   * Returns an list of values in the list.
   */
  values(): ArrayIterator<TNode>;
}
