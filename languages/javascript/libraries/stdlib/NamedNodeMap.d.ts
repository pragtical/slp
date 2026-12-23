/**
 * The **`NamedNodeMap`** interface represents a collection of Attr objects. Objects inside a NamedNodeMap are not in any particular order, unlike NodeList, although they may be accessed by an index as in an array.
 */
declare class NamedNodeMap {

  /**
   * The read-only **`length`** property of the NamedNodeMap interface is the number of objects stored in the map.
   */
  length: number;

  /**
   * The **`getNamedItem()`** method of the NamedNodeMap interface returns the Attr corresponding to the given name, or null if there is no corresponding attribute.
   */
  getNamedItem(qualifiedName: string): Attr | null;

  /**
   * The **`getNamedItemNS()`** method of the NamedNodeMap interface returns the Attr corresponding to the given local name in the given namespace, or null if there is no corresponding attribute.
   */
  getNamedItemNS(namespace: string | null, localName: string): Attr | null;

  /**
   * The **`item()`** method of the NamedNodeMap interface returns the item in the map matching the index.
   */
  item(index: number): Attr | null;

  /**
   * The **`removeNamedItem()`** method of the NamedNodeMap interface removes the Attr corresponding to the given name from the map.
   */
  removeNamedItem(qualifiedName: string): Attr;

  /**
   * The **`removeNamedItemNS()`** method of the NamedNodeMap interface removes the Attr corresponding to the given namespace and local name from the map.
   */
  removeNamedItemNS(namespace: string | null, localName: string): Attr;

  /**
   * The **`setNamedItem()`** method of the NamedNodeMap interface puts the Attr identified by its name in the map. If there is already an Attr with the same name in the map, it is replaced.
   */
  setNamedItem(attr: Attr): Attr | null;

  /**
   * The **`setNamedItemNS()`** method of the NamedNodeMap interface puts the Attr identified by its name in the map. If there was already an Attr with the same name in the map, it is replaced.
   */
  setNamedItemNS(attr: Attr): Attr | null;

  /**
   * Prototype shared by instances of `NamedNodeMap`. Use it to inspect the instance API.
   */
  static prototype: NamedNodeMap;

  /**
   * Construct an instance with `new NamedNodeMap()`.
   *
   * The **`NamedNodeMap`** interface represents a collection of Attr objects. Objects inside a NamedNodeMap are not in any particular order, unlike NodeList, although they may be accessed by an index as in an array.
   */
  constructor();
}
