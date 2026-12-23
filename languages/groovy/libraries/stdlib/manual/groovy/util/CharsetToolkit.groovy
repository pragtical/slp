import groovy.util.CharsetToolkit;

/** Use `groovy.util.CharsetToolkit` to access these members. */
class CharsetToolkit {

  /** Retrieves all the available Charsets on the platform, among which the default charset. */
  static Charset[] getAvailableCharsets();

  /** Returns the detected charset, computing it on first access. */
  Charset getCharset();

  /** Retrieves the default Charset */
  Charset getDefaultCharset();

  /** Retrieve the default charset of the system. */
  static Charset getDefaultSystemCharset();

  /** Gets the enforce8Bit flag, in case we do not want to ever get a US-ASCII encoding. */
  boolean getEnforce8Bit();

  /** Gets a BufferedReader (indeed a LineNumberReader) from the File specified in the constructor of CharsetToolkit using the charset discovered or the default charset if an 8-bit Charset is encountered. */
  BufferedReader getReader();

  /** Has a Byte Order Marker for UTF-16 Big Endian (utf-16 and ucs-2). */
  boolean hasUTF16BEBom();

  /** Has a Byte Order Marker for UTF-16 Low Endian (ucs-2le, ucs-4le, and ucs-16le). */
  boolean hasUTF16LEBom();

  /** Has a Byte Order Marker for UTF-8 (Used by Microsoft's Notepad and other editors). */
  boolean hasUTF8Bom();

  /** Defines the default Charset used in case the buffer represents an 8-bit Charset. */
  void setDefaultCharset(Charset defaultCharset);

  /** If US-ASCII is recognized, enforce to return the default encoding, rather than US-ASCII. It might be a file without any special character in the range 128-255, but that may be or become a file encoded with the default charset rather than US-ASCII. */
  void setEnforce8Bit(boolean enforce);

}
