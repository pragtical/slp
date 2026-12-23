/**
 * The **`CharacterData`** abstract interface represents a Node object that contains characters. This is an abstract interface, meaning there aren't any objects of type CharacterData: it is implemented by other interfaces like Text, Comment, CDATASection, or ProcessingInstruction, which aren't abstract.
 */
declare class CharacterData extends Node,ChildNode,NonDocumentTypeChildNode {

  /**
   * The **`data`** property of the CharacterData interface represent the value of the current object's data.
   */
  data: string;

  /**
   * The read-only **`CharacterData.length`** property returns the number of characters in the contained data, as a positive integer.
   */
  length: number;

  /**
   * Required owner document for `CharacterData`. Supply the field as `ownerDocument: Document`.
   */
  ownerDocument: Document;

  /**
   * The **`appendData()`** method of the CharacterData interface adds the provided data to the end of the node's current data.
   */
  appendData(data: string): void;

  /**
   * The **`deleteData()`** method of the CharacterData interface removes all or part of the data from this CharacterData node.
   */
  deleteData(offset: number, count: number): void;

  /**
   * The **`insertData()`** method of the CharacterData interface inserts the provided data into this CharacterData node's current data, at the provided offset from the start of the existing data. The provided data is spliced into the existing data.
   */
  insertData(offset: number, data: string): void;

  /**
   * The **`replaceData()`** method of the CharacterData interface removes a certain number of characters of the existing text in a given CharacterData node and replaces those characters with the text provided.
   */
  replaceData(offset: number, count: number, data: string): void;

  /**
   * The **`substringData()`** method of the CharacterData interface returns a portion of the existing data, starting at the specified index and extending for a given number of characters afterwards.
   */
  substringData(offset: number, count: number): string;

  /**
   * The `textContent` property of the `Node` interface represents the text content of the node and its descendants.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/textContent)
   */
  textContent: string;

  /**
   * Prototype shared by instances of `CharacterData`. Use it to inspect the instance API.
   */
  static prototype: CharacterData;

  /**
   * Construct an instance with `new CharacterData()`.
   *
   * The **`CharacterData`** abstract interface represents a Node object that contains characters. This is an abstract interface, meaning there aren't any objects of type CharacterData: it is implemented by other interfaces like Text, Comment, CDATASection, or ProcessingInstruction, which aren't abstract.
   */
  constructor();
}
