/**
 * The **`Range`** interface represents a fragment of a document that can contain nodes and parts of text nodes.
 */
declare class Range extends AbstractRange {

  /**
   * The **`Range.commonAncestorContainer`** read-only property returns the deepest — or furthest down the document tree — Node that contains both boundary points of the Range. This means that if startContainer and endContainer both refer to the same node, this node is the common ancestor container.
   */
  commonAncestorContainer: Node;

  /**
   * The **`cloneContents()`** method of the Range interface copies the selected Node children of the range's commonAncestorContainer and puts them in a new DocumentFragment object.
   */
  cloneContents(): DocumentFragment;

  /**
   * The **`Range.cloneRange()`** method returns a Range object with boundary points identical to the cloned Range.
   */
  cloneRange(): Range;

  /**
   * The **`collapse()`** method of the Range interface collapses the Range to one of its boundary points.
   */
  collapse(toStart?: boolean): void;

  /**
   * The **`compareBoundaryPoints()`** method of the Range interface compares the boundary points of the Range with those of another range.
   */
  compareBoundaryPoints(how: number, sourceRange: Range): number;

  /**
   * The **`comparePoint()`** method of the Range interface determines whether a specified point is before, within, or after the Range. The point is specified by a reference node and an offset within that node.
   */
  comparePoint(node: Node, offset: number): number;

  /**
   * The **`Range.createContextualFragment()`** method of the Range interface returns a DocumentFragment representing the parsed input HTML or XML.
   */
  createContextualFragment(string: string): DocumentFragment;

  /**
   * The **`Range.deleteContents()`** method removes all completely-selected nodes within this range from the document. For the partially selected nodes at the start or end of the range, only the selected portion of the text is deleted, while the node itself remains intact. Afterwards, the range is collapsed to the end of the last selected node.
   */
  deleteContents(): void;

  /**
   * The **`Range.detach()`** method does nothing. It used to disable the Range object and enable the browser to release associated resources. The method has been kept for compatibility.
   */
  detach(): void;

  /**
   * The **`extractContents()`** method of the Range interface is similar to a combination of Range.cloneContents() and Range.deleteContents(). It removes the child Nodes of the range from the document, clones them, and returns them as a new DocumentFragment object. For partially selected nodes, only the selected text is deleted, but all containing parent nodes up to the common ancestor are cloned as well, resulting in two copies of these nodes, one in the original document and one in the extracted fragment.
   */
  extractContents(): DocumentFragment;

  /**
   * The **`Range.getBoundingClientRect()`** method returns a DOMRect object that bounds the contents of the range; this is a rectangle enclosing the union of the bounding rectangles for all the elements in the range.
   */
  getBoundingClientRect(): DOMRect;

  /**
   * The **`Range.getClientRects()`** method returns a list of DOMRect objects representing the area of the screen occupied by the range. This is created by aggregating the results of calls to Element.getClientRects() for all the elements in the range.
   */
  getClientRects(): DOMRectList;

  /**
   * The **`Range.insertNode()`** method inserts a node at the start of the Range.
   */
  insertNode(node: Node): void;

  /**
   * The **`Range.intersectsNode()`** method returns a boolean indicating whether the given Node intersects the Range.
   */
  intersectsNode(node: Node): boolean;

  /**
   * The **`isPointInRange()`** method of the Range interface determines whether a specified point is within the Range. The point is specified by a reference node and an offset within that node. It is equivalent to calling Range.comparePoint() and checking if the result is 0.
   */
  isPointInRange(node: Node, offset: number): boolean;

  /**
   * The **`Range.selectNode()`** method sets the Range to contain the Node and its contents. The parent Node of the start and end of the Range will be the same as the parent of the referenceNode.
   */
  selectNode(node: Node): void;

  /**
   * The **`Range.selectNodeContents()`** method sets the Range to contain the contents of a Node.
   */
  selectNodeContents(node: Node): void;

  /**
   * The **`Range.setEnd()`** method sets the end position of a Range to be located at the given offset into the specified node. Setting the end point above (higher in the document) than the start point will result in a collapsed range with the start and end points both set to the specified end position.
   */
  setEnd(node: Node, offset: number): void;

  /**
   * The **`Range.setEndAfter()`** method sets the end position of a Range relative to another Node. The parent Node of end of the Range will be the same as that for the referenceNode.
   */
  setEndAfter(node: Node): void;

  /**
   * The **`Range.setEndBefore()`** method sets the end position of a Range relative to another Node. The parent Node of end of the Range will be the same as that for the referenceNode.
   */
  setEndBefore(node: Node): void;

  /**
   * The **`Range.setStart()`** method sets the start position of a Range.
   */
  setStart(node: Node, offset: number): void;

  /**
   * The **`Range.setStartAfter()`** method sets the start position of a Range relative to a Node. The parent Node of the start of the Range will be the same as that for the referenceNode.
   */
  setStartAfter(node: Node): void;

  /**
   * The **`Range.setStartBefore()`** method sets the start position of a Range relative to another Node. The parent Node of the start of the Range will be the same as that for the referenceNode.
   */
  setStartBefore(node: Node): void;

  /**
   * The **`surroundContents()`** method of the Range interface surrounds the selected content by a provided node. It extracts the contents of the range, replaces the children of newParent with the extracted contents, inserts newParent at the location of the extracted contents, and makes the range select newParent.
   */
  surroundContents(newParent: Node): void;

  /**
   * The `Range.toString()` method is a `stringifier` returning the text of the `Range`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Range/toString)
   */
  toString(): string;

  /**
   * Named value for to start on `Range`. Compare against `Range.START_TO_START` to avoid depending on the numeric code.
   */
  START_TO_START: 0;

  /**
   * Named value for to end on `Range`. Compare against `Range.START_TO_END` to avoid depending on the numeric code.
   */
  START_TO_END: 1;

  /**
   * Named value for to end on `Range`. Compare against `Range.END_TO_END` to avoid depending on the numeric code.
   */
  END_TO_END: 2;

  /**
   * Named value for to start on `Range`. Compare against `Range.END_TO_START` to avoid depending on the numeric code.
   */
  END_TO_START: 3;

  /**
   * Prototype shared by instances of `Range`. Use it to inspect the instance API.
   */
  static prototype: Range;

  /**
   * Construct an instance with `new Range()`.
   *
   * The **`Range`** interface represents a fragment of a document that can contain nodes and parts of text nodes.
   */
  constructor();

  /**
   * Named value for to start on `Range`. Compare against `Range.START_TO_START` to avoid depending on the numeric code.
   */
  static START_TO_START: 0;

  /**
   * Named value for to end on `Range`. Compare against `Range.START_TO_END` to avoid depending on the numeric code.
   */
  static START_TO_END: 1;

  /**
   * Named value for to end on `Range`. Compare against `Range.END_TO_END` to avoid depending on the numeric code.
   */
  static END_TO_END: 2;

  /**
   * Named value for to start on `Range`. Compare against `Range.END_TO_START` to avoid depending on the numeric code.
   */
  static END_TO_START: 3;
}
