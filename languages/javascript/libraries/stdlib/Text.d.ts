/**
 * The **`Text`** interface represents a text node in a DOM tree.
 */
declare class Text extends CharacterData,Slottable {

  /**
   * The read-only **`wholeText`** property of the Text interface returns the full text of all Text nodes logically adjacent to the node. The text is concatenated in document order. This allows specifying any text node and obtaining all adjacent text as a single string.
   */
  wholeText: string;

  /**
   * The **`splitText()`** method of the Text interface breaks the Text node into two nodes at the specified offset, keeping both nodes in the tree as siblings.
   */
  splitText(offset: number): Text;

  /**
   * Prototype shared by instances of `Text`. Use it to inspect the instance API.
   */
  static prototype: Text;

  /**
   * Construct an instance with `new Text(data)`.
   *
   * The **`Text`** interface represents a text node in a DOM tree.
   */
  constructor(data?: string);
}
