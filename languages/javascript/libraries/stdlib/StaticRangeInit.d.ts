/**
 * Pass an options object to `new StaticRange()`. Include `endContainer`, `endOffset`, `startContainer` and `startOffset`.
 */
declare class StaticRangeInit {

  /**
   * The `Node` in which the end point of the range is located.
   */
  endContainer: Node;

  /**
   * The offset into the node indicated by `endOffset` at which the last
   */
  endOffset: number;

  /**
   * The `Node` in which the starting point of the range is located.
   */
  startContainer: Node;

  /**
   * The offset into the starting node at which the first character of the range is
   */
  startOffset: number;
}
