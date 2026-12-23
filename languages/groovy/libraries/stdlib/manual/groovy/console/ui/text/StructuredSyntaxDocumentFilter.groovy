import groovy.console.ui.text.StructuredSyntaxDocumentFilter;

/** Use `groovy.console.ui.text.StructuredSyntaxDocumentFilter` to access these members. */
class StructuredSyntaxDocumentFilter {

  /** Create a new LexerNode for adding to root. */
  StructuredSyntaxDocumentFilter.LexerNode createLexerNode();

  /** Get the root node for lexing the document. Children can be added such that matching patterns can be further parsed if required. */
  StructuredSyntaxDocumentFilter.LexerNode getRootNode();

  /** Insert a string into the document, and then parse it if the parser has been set. */
  void insertString(FilterBypass fb, int offset, String text, AttributeSet attrs);

  /** Returns the fallback style for unmatched text. */
  Style getDefaultStyle();

  /** Call `StructuredSyntaxDocumentFilter.isInitialized()`. */
  boolean isInitialized();

  /** Parses the supplied buffer and applies styles to matching ranges. */
  void parse(CharBuffer buffer, int offset, int length);

  /** Registers a child lexer for matches of the supplied expression. */
  void putChild(String regexp, StructuredSyntaxDocumentFilter.LexerNode node);

  /** Associates a style with matches of the supplied expression. */
  void putStyle(String regexp, Style style);

  /** Removes the child lexer registered for the supplied expression. */
  void removeChild(String regexp);

  /** Removes the style associated with the supplied expression. */
  void removeStyle(String regexp);

  /** Sets the fallback style for unmatched text. */
  void setDefaultStyle(Style style);

  /** Returns the inclusive end offset. */
  int end();

  /** Call `StructuredSyntaxDocumentFilter.getDelimeterSize()`. */
  @Deprecatedpublic int getDelimeterSize();

  /** Returns the delimiter width used by this run. */
  int getDelimiterSize();

  /** Returns the run length. */
  int length();

  /** Returns the inclusive start offset. */
  int start();

  /** Returns a textual description of the run bounds. */
  String toString();

  /** Remove a string from the document, and then parse it if the parser has been set. */
  void remove(FilterBypass fb, int offset, int length);

  /** Replace a string in the document, and then parse it if the parser has been set. */
  void replace(FilterBypass fb, int offset, int length, String text, AttributeSet attrs);

}
