/**
 * The **`MutationRecord`** is a read-only interface that represents an individual DOM mutation observed by a MutationObserver. It is the object inside the array passed to the callback of a MutationObserver.
 */
declare class MutationRecord {

  /**
   * The MutationRecord read-only property **`addedNodes`** is a NodeList of nodes added to a target node by a mutation observed with a MutationObserver.
   */
  addedNodes: NodeList;

  /**
   * The MutationRecord read-only property **`attributeName`** contains the name of a changed attribute belonging to a node that is observed by a MutationObserver.
   */
  attributeName: string | null;

  /**
   * The MutationRecord read-only property **`attributeNamespace`** is the namespace of the mutated attribute in the MutationRecord observed by a MutationObserver.
   */
  attributeNamespace: string | null;

  /**
   * The MutationRecord read-only property **`nextSibling`** is the next sibling of an added or removed child node of the target of a MutationObserver.
   */
  nextSibling: Node | null;

  /**
   * The MutationRecord read-only property **`oldValue`** contains the character data or attribute value of an observed node before it was changed.
   */
  oldValue: string | null;

  /**
   * The MutationRecord read-only property **`previousSibling`** is the previous sibling of an added or removed child node of the target of a MutationObserver.
   */
  previousSibling: Node | null;

  /**
   * The MutationRecord read-only property **`removedNodes`** is a NodeList of nodes removed from a target node by a mutation observed with a MutationObserver.
   */
  removedNodes: NodeList;

  /**
   * The MutationRecord read-only property **`target`** is the target (i.e., the mutated/changed node) of a mutation observed with a MutationObserver.
   */
  target: Node;

  /**
   * The MutationRecord read-only property **`type`** is the type of the MutationRecord observed by a MutationObserver.
   */
  type: MutationRecordType;

  /**
   * Prototype shared by instances of `MutationRecord`. Use it to inspect the instance API.
   */
  static prototype: MutationRecord;

  /**
   * Construct an instance with `new MutationRecord()`.
   *
   * The **`MutationRecord`** is a read-only interface that represents an individual DOM mutation observed by a MutationObserver. It is the object inside the array passed to the callback of a MutationObserver.
   */
  constructor();
}
