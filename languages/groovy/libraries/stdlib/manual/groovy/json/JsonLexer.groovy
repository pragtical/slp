import groovy.json.JsonLexer;

/** Use `groovy.json.JsonLexer` to access these members. */
class JsonLexer {

  /** Underlying reader from which to read the JSON tokens. This reader is an instance of LineColumnReader, to keep track of line and column positions. */
  LineColumnReader getReader();

  /** Iterator method to know if another token follows, or if we've reached the end of the stream. */
  boolean hasNext();

  /** Iterator method to get the next token of the stream. */
  JsonToken next();

  /** Call `JsonLexer.nextToken()`. */
  JsonToken nextToken();

  /** Method not implemented. */
  void remove();

  /** Skips all the whitespace characters and moves the cursor to the next non-space character. */
  int skipWhitespace();

  /** Replace unicode escape and other control characters with real characters */
  static String unescape(String input);

}
