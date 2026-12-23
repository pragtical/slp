import groovy.util.IndentPrinter;

/** Use `groovy.util.IndentPrinter` to access these members. */
class IndentPrinter {

  /** Decreases the indentation level by one. */
  void decrementIndent();

  /** Flushes the underlying writer. */
  void flush();

  /** Indicates whether println(String) should emit indentation automatically. */
  boolean getAutoIndent();

  /** Returns the current indentation level. */
  int getIndentLevel();

  /** Increases the indentation level by one. */
  void incrementIndent();

  /** Prints a character. */
  void print(char c);

  /** Prints a string. */
  void print(String text);

  /** Prints the current indent level. */
  void printIndent();

  /** Prints an end-of-line character (if enabled via addNewLines property). Defaults to outputting a single '\n' character but by using a custom Writer, e.g. PlatformLineWriter, you can get platform-specific end-of-line characters. */
  void println();

  /** Prints a string followed by an end of line character. */
  void println(String text);

  /** Enables or disables automatic indentation for println(String). */
  void setAutoIndent(boolean autoIndent);

  /** Sets the indentation level. */
  void setIndentLevel(int indentLevel);

}
