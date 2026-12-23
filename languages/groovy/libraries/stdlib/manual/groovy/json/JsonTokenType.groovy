import groovy.json.JsonTokenType;

/** Use `groovy.json.JsonTokenType` to access these members. */
class JsonTokenType {

  /** Returns the human-readable description of this token type. */
  String getLabel();

  /** Returns the validator used to recognize this token type. */
  Object getValidator();

  /** Tells if an input string matches a token. */
  boolean matching(String input);

  /** Find which JSON value might be starting with a given character */
  static JsonTokenType startingWith(char c);

}
