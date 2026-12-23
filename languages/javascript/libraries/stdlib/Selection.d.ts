/**
 * A **`Selection`** object represents the range of text selected by the user or the current position of the caret. Each document is associated with a unique selection object, which can be retrieved by document.getSelection() or window.getSelection() and then be examined and modified.
 */
declare class Selection {

  /**
   * The **`Selection.anchorNode`** read-only property returns the Node in which the selection begins. It can return null if selection never existed in the document (e.g., an iframe that was never clicked on, or the node belongs to another document tree).
   */
  anchorNode: Node | null;

  /**
   * The **`Selection.anchorOffset`** read-only property returns the number of characters that the selection's anchor is offset within the Selection.anchorNode if said node is of type Text, CDATASection or Comment.
   */
  anchorOffset: number;

  /**
   * The **`direction`** read-only property of the Selection interface is a string that provides the direction of the current selection.
   */
  direction: string;

  /**
   * The **`Selection.focusNode`** read-only property returns the Node in which the selection ends. It can return null if selection never existed in the document (e.g., an iframe that was never clicked on, or the node belongs to another document tree).
   */
  focusNode: Node | null;

  /**
   * The **`Selection.focusOffset`** read-only property returns the number of characters that the selection's focus is offset within the Selection.focusNode if said node is of type Text, CDATASection or Comment.
   */
  focusOffset: number;

  /**
   * The **`Selection.isCollapsed`** read-only property returns a boolean value which indicates whether or not there is currently any text selected. No text is selected when the selection's start and end points are at the same position in the content.
   */
  isCollapsed: boolean;

  /**
   * The **`Selection.rangeCount`** read-only property returns the number of ranges in the selection.
   */
  rangeCount: number;

  /**
   * The **`type`** read-only property of the Selection interface returns a string describing the type of the current selection.
   */
  type: string;

  /**
   * The **`Selection.addRange()`** method adds a Range to a Selection.
   */
  addRange(range: Range): void;

  /**
   * The **`Selection.collapse()`** method collapses the current selection to a single point. The document is not modified. If the content is focused and editable, the caret will blink there.
   */
  collapse(node: Node | null, offset?: number): void;

  /**
   * The **`Selection.collapseToEnd()`** method collapses the selection to the end of the last range in the selection. If the content of the selection is focused and editable, the caret will blink there.
   */
  collapseToEnd(): void;

  /**
   * The **`Selection.collapseToStart()`** method collapses the selection to the start of the first range in the selection. If the content of the selection is focused and editable, the caret will blink there.
   */
  collapseToStart(): void;

  /**
   * The **`Selection.containsNode()`** method indicates whether a specified node is part of the selection.
   */
  containsNode(node: Node, allowPartialContainment?: boolean): boolean;

  /**
   * The **`deleteFromDocument()`** method of the Selection interface invokes the Range.deleteContents() method on the selected Range.
   */
  deleteFromDocument(): void;

  /**
   * The **`Selection.empty()`** method removes all ranges from the selection, leaving the anchorNode and focusNode properties equal to null and nothing selected. When this method is called, a selectionchange event is fired at the document.
   */
  empty(): void;

  /**
   * The **`Selection.extend()`** method moves the focus of the selection to a specified point. The anchor of the selection does not move. The selection will be from the anchor to the new focus, regardless of direction.
   */
  extend(node: Node, offset?: number): void;

  /**
   * The **`Selection.getComposedRanges()`** method returns an array of StaticRange objects representing the current selection ranges, and can return ranges that potentially cross shadow boundaries.
   */
  getComposedRanges(options?: GetComposedRangesOptions): StaticRange[];

  /**
   * The **`getRangeAt()`** method of the Selection interface returns a range object representing a currently selected range.
   */
  getRangeAt(index: number): Range;

  /**
   * The **`Selection.modify()`** method applies a change to the current selection or cursor position, using simple textual commands.
   */
  modify(alter?: string, direction?: string, granularity?: string): void;

  /**
   * The **`Selection.removeAllRanges()`** method removes all ranges from the selection, leaving the anchorNode and focusNode properties equal to null and nothing selected. When this method is called, a selectionchange event is fired at the document.
   */
  removeAllRanges(): void;

  /**
   * The **`Selection.removeRange()`** method removes a range from a selection.
   */
  removeRange(range: Range): void;

  /**
   * The **`Selection.selectAllChildren()`** method adds all the children of the specified node to the selection. Previous selection is lost.
   */
  selectAllChildren(node: Node): void;

  /**
   * The **`setBaseAndExtent()`** method of the Selection interface sets the selection to be a range including all or parts of two specified DOM nodes, and any content located between them.
   */
  setBaseAndExtent(anchorNode: Node, anchorOffset: number, focusNode: Node, focusOffset: number): void;

  /**
   * The **`Selection.setPosition()`** method collapses the current selection to a single point. The document is not modified. If the content is focused and editable, the caret will blink there.
   */
  setPosition(node: Node | null, offset?: number): void;

  /**
   * The `Selection.toString()` method returns a string currently being represented by the selection object, i.e., the currently selected text.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Selection/toString)
   */
  toString(): string;

  /**
   * Prototype shared by instances of `Selection`. Use it to inspect the instance API.
   */
  static prototype: Selection;

  /**
   * Construct an instance with `new Selection()`.
   *
   * A **`Selection`** object represents the range of text selected by the user or the current position of the caret. Each document is associated with a unique selection object, which can be retrieved by document.getSelection() or window.getSelection() and then be examined and modified.
   */
  constructor();
}
