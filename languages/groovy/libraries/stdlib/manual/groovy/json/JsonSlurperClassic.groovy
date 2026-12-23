import groovy.json.JsonSlurperClassic;

/** Use `groovy.json.JsonSlurperClassic` to access these members. */
class JsonSlurperClassic {

  /** Returns the maximum nesting depth of arrays/objects the parser will accept. */
  int getMaxNestingDepth();

  /** Returns the maximum length permitted for a single number token. */
  int getMaxNumberLength();

  /** Parse a JSON data structure from content within a given File. */
  Object parse(File file);

  /** Parse a JSON data structure from content within a given File. */
  Object parse(File file, String charset);

  /** Parse a JSON data structure from content from a reader */
  Object parse(Reader reader);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url, String charset);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url, Map params);

  /** Parse a JSON data structure from content at a given URL. */
  Object parse(URL url, Map params, String charset);

  /** Parse a JSON data structure from content at a given URL. Convenience variant when using Groovy named parameters for the connection params. */
  Object parse(Map params, URL url);

  /** Parse a JSON data structure from content at a given URL. Convenience variant when using Groovy named parameters for the connection params. */
  Object parse(Map params, URL url, String charset);

  /** Parse a text representation of a JSON data structure */
  Object parseText(String text);

  /** Sets the maximum nesting depth of arrays/objects the parser will accept before throwing a JsonException. A value of 0 or less disables the check. */
  void setMaxNestingDepth(int maxNestingDepth);

  /** Sets the maximum length, in characters, of a single number token the parser will accept before throwing a JsonException. A value of 0 or less disables the check. */
  void setMaxNumberLength(int maxNumberLength);

}
