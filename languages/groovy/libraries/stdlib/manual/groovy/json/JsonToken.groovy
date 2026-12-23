import groovy.json.JsonToken;

/** Use `groovy.json.JsonToken` to access these members. */
class JsonToken {

  /** Returns the ending column of this token. */
  long getEndColumn();

  /** Returns the ending line of this token. */
  long getEndLine();

  /** Returns the starting column of this token. */
  long getStartColumn();

  /** Returns the starting line of this token. */
  long getStartLine();

  /** Returns the token text. */
  String getText();

  /** Returns the token type. */
  JsonTokenType getType();

  /** Return the value represented by this token (i.e. a number, a string, a boolean or null). For numbers, BigDecimal is returned for decimals and Integer, Long or BigInteger for integral numbers. */
  Object getValue();

  /** Sets the ending column of this token. */
  void setEndColumn(long endColumn);

  /** Sets the ending line of this token. */
  void setEndLine(long endLine);

  /** Sets the starting column of this token. */
  void setStartColumn(long startColumn);

  /** Sets the starting line of this token. */
  void setStartLine(long startLine);

  /** Sets the token text. */
  void setText(String text);

  /** Sets the token type. */
  void setType(JsonTokenType type);

  /** Returns a debug string containing the token text, type, and source positions. */
  String toString();

}
