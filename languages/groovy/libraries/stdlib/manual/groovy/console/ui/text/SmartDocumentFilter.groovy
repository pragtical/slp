import groovy.console.ui.text.SmartDocumentFilter;

/** Use `groovy.console.ui.text.SmartDocumentFilter` to access these members. */
class SmartDocumentFilter {

  /** Returns the tokens produced by the most recent successful parse. */
  List<Token> getLatestTokenList();

  /** Returns the character range scheduled for selective re-rendering. */
  Tuple2<Integer, Integer> getRenderRange();

  /** Invoked prior to insertion of text into the specified Document. Subclasses that want to conditionally allow insertion should override this and only call supers implementation as necessary, or call directly into the FilterBypass. */
  void insertString(FilterBypass fb, int offset, String text, AttributeSet attrs);

  /** Indicates whether the cached token list reflects the current document text. */
  boolean isLatest();

  /** Invoked prior to removal of the specified region in the specified Document. Subclasses that want to conditionally allow removal should override this and only call supers implementation as necessary, or call directly into the FilterBypass as necessary. */
  void remove(FilterBypass fb, int offset, int length);

  /** Forces a full re-parse and re-render of the document with current styles. Clears the incremental-render cache first so every token is restyled, not just the ones that differ from the last parse. */
  void reparseDocument();

  /** Invoked prior to replacing a region of text in the specified Document. Subclasses that want to conditionally allow replace should override this and only call supers implementation as necessary, or call directly into the FilterBypass. */
  void replace(FilterBypass fb, int offset, int length, String text, AttributeSet attrs);

  /** Limits rendering to the supplied character range for the next parse. */
  void setRenderRange(Tuple2<Integer, Integer> renderRange);

  /** Updates all SmartDocumentFilter styles with current theme colors. Attribute values are sourced from ThemeManager so custom .theme files feed both this (ANTLR-token-driven) path and the regex-driven GroovyFilter path from one place. Called at init time and on theme switch. */
  static void updateStyles();

}
