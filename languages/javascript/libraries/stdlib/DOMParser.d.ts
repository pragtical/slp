/**
 * The **`DOMParser`** interface provides the ability to parse XML or HTML source code from a string into a DOM Document.
 */
declare class DOMParser {

  /**
   * The **`parseFromString()`** method of the DOMParser interface parses an input containing either HTML or XML, returning a Document with the type given in the contentType property.
   */
  parseFromString(string: string, type: DOMParserSupportedType): Document;

  /**
   * Prototype shared by instances of `DOMParser`. Use it to inspect the instance API.
   */
  static prototype: DOMParser;

  /**
   * Construct an instance with `new DOMParser()`.
   *
   * The **`DOMParser`** interface provides the ability to parse XML or HTML source code from a string into a DOM Document.
   */
  constructor();
}
