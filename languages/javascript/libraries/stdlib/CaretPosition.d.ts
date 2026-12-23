/**
 * The **`CaretPosition`** interface represents the caret position, an indicator for the text insertion point. You can get a CaretPosition using the Document.caretPositionFromPoint() method.
 */
declare class CaretPosition {

  /**
   * The **`offset`** property of the CaretPosition interface returns an integer representing the offset of the selection in the caret position node.
   */
  offset: number;

  /**
   * The **`offsetNode`** property of the CaretPosition interface returns a Node containing the found node at the caret's position.
   */
  offsetNode: Node;

  /**
   * The **`getClientRect()`** method of the CaretPosition interface returns the client rectangle for the caret range.
   */
  getClientRect(): DOMRect | null;

  /**
   * Prototype shared by instances of `CaretPosition`. Use it to inspect the instance API.
   */
  static prototype: CaretPosition;

  /**
   * Construct an instance with `new CaretPosition()`.
   *
   * The **`CaretPosition`** interface represents the caret position, an indicator for the text insertion point. You can get a CaretPosition using the Document.caretPositionFromPoint() method.
   */
  constructor();
}
