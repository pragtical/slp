/**
 * The **`AbstractRange`** abstract interface is the base class upon which all DOM range types are defined. A range is an object that indicates the start and end points of a section of content within the document.
 */
declare class AbstractRange {

  /**
   * The read-only **`collapsed`** property of the AbstractRange interface returns true if the range's start position and end position are the same.
   */
  collapsed: boolean;

  /**
   * The read-only **`endContainer`** property of the AbstractRange interface returns the Node in which the end of the range is located.
   */
  endContainer: Node;

  /**
   * The **`endOffset`** property of the AbstractRange interface returns the offset into the end node of the range's end position.
   */
  endOffset: number;

  /**
   * The read-only **`startContainer`** property of the AbstractRange interface returns the Node in which the start of the range is located.
   */
  startContainer: Node;

  /**
   * The read-only **`startOffset`** property of the AbstractRange interface returns the offset into the start node of the range's start position.
   */
  startOffset: number;

  /**
   * Prototype shared by instances of `AbstractRange`. Use it to inspect the instance API.
   */
  static prototype: AbstractRange;

  /**
   * Construct an instance with `new AbstractRange()`.
   *
   * The **`AbstractRange`** abstract interface is the base class upon which all DOM range types are defined. A range is an object that indicates the start and end points of a section of content within the document.
   */
  constructor();
}
