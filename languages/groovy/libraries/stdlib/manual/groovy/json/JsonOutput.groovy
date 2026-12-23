import groovy.json.JsonOutput;

/** Use `groovy.json.JsonOutput` to access these members. */
class JsonOutput {

  /** Returns the raw JSON text. */
  CharSequence getText();

  /** Returns the wrapped raw JSON text. */
  String toString();

  /** Pretty print a JSON payload. */
  static String prettyPrint(String jsonPayload);

  /** Pretty print a JSON payload. */
  static String prettyPrint(String jsonPayload, boolean disableUnicodeEscaping);

  /** Pretty print a JSON payload, bounding its nesting depth explicitly. */
  static String prettyPrint(String jsonPayload, boolean disableUnicodeEscaping, int maxNestingDepth);

  /** Call `JsonOutput.toJson(Closure closure)`. */
  static String toJson(Closure closure);

  /** Call `JsonOutput.toJson(Expando expando)`. */
  static String toJson(Expando expando);

  /** Call `JsonOutput.toJson(Boolean bool)`. */
  static String toJson(Boolean bool);

  /** Call `JsonOutput.toJson(Character c)`. */
  static String toJson(Character c);

  /** Call `JsonOutput.toJson(Number n)`. */
  static String toJson(Number n);

  /** Call `JsonOutput.toJson(Object object)`. */
  static String toJson(Object object);

  /** Call `JsonOutput.toJson(String s)`. */
  static String toJson(String s);

  /** Call `JsonOutput.toJson(URL url)`. */
  static String toJson(URL url);

  /** Format a calendar instance that is parseable from JavaScript, according to ISO-8601. */
  static String toJson(Calendar cal);

  /** Format a date that is parseable from JavaScript, according to ISO-8601. */
  static String toJson(Date date);

  /** Call `JsonOutput.toJson(Map m)`. */
  static String toJson(Map m);

  /** Call `JsonOutput.toJson(UUID uuid)`. */
  static String toJson(UUID uuid);

  /** Obtains JSON unescaped text for the given text */
  static JsonOutput.JsonUnescaped unescaped(CharSequence text);

}
