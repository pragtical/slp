import groovy.json.StringEscapeUtils;

/** Use `groovy.json.StringEscapeUtils` to access these members. */
class StringEscapeUtils {

  /** Escapes the characters in a String using Java String rules to a Writer. */
  static void escapeJava(Writer out, String str);

  /** Escapes the characters in a String using Java String rules. */
  static String escapeJava(String str);

  /** Escapes the characters in a String using JavaScript String rules to a Writer. */
  static void escapeJavaScript(Writer out, String str);

  /** Escapes the characters in a String using JavaScript String rules. */
  static String escapeJavaScript(String str);

  /** Unescapes any Java literals found in the String to a Writer. */
  static void unescapeJava(Writer out, String str);

  /** Unescapes any Java literals found in the String. For example, it will turn a sequence of '\' and 'n' into a newline character, unless the '\' is preceded by another '\'. */
  static String unescapeJava(String str);

  /** Unescapes any JavaScript literals found in the String to a Writer. */
  static void unescapeJavaScript(Writer out, String str);

  /** Unescapes any JavaScript literals found in the String. */
  static String unescapeJavaScript(String str);

}
