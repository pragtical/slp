import groovy.text.TemplateParseException;

/** Use `groovy.text.TemplateParseException` to access these members. */
class TemplateParseException {

  /** Returns the column where parsing failed. */
  int getColumn();

  /** Returns the line where parsing failed. */
  int getLineNumber();

}
