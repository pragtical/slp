import groovy.json.JsonParser;

/** Use `groovy.json.JsonParser` to access these members. */
class JsonParser {

  /** Parses JSON text from a byte array. */
  Object parse(byte[] bytes);

  /** Parses JSON text from a byte array using the supplied charset. */
  Object parse(byte[] bytes, String charset);

  /** Parses JSON text from a character array. */
  Object parse(char[] chars);

  /** Parses JSON content read from a file using the supplied charset. */
  Object parse(File file, String charset);

  /** Parses JSON content read from an input stream. */
  Object parse(InputStream input);

  /** Parses JSON content read from an input stream using the supplied charset. */
  Object parse(InputStream input, String charset);

  /** Parses JSON text read from a Reader. */
  Object parse(Reader reader);

  /** Parses JSON text from a character sequence. */
  Object parse(CharSequence charSequence);

  /** Parses JSON text from a String. */
  Object parse(String jsonString);

}
