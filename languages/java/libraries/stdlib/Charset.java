import java.nio.charset.Charset;

/**
 * A named mapping between sequences of sixteen-bit Unicode code units and sequences of bytes.
 */
public class Charset extends Comparable {

  /**
   * Tells whether the named charset is supported.
   * @param charsetName The name of the requested charset; may be either a canonical name or an alias
   * @return `true` if, and only if, support for the named charset is available in the current Java virtual machine
   * @throws IllegalCharsetNameException If the given charset name is illegal
   * @throws IllegalArgumentException If the given `charsetName` is null
   */
  public static boolean isSupported(String charsetName);

  /**
   * Returns a charset object for the named charset.
   * @param charsetName The name of the requested charset; may be either a canonical name or an alias
   * @return A charset object for the named charset
   * @throws IllegalCharsetNameException If the given charset name is illegal
   * @throws IllegalArgumentException If the given `charsetName` is null
   * @throws UnsupportedCharsetException If no support for the named charset is available in this instance of the Java virtual machine
   */
  public static Charset forName(String charsetName);

  /**
   * Returns a charset object for the named charset.
   * @param charsetName The name of the requested charset; may be either a canonical name or an alias
   * @param fallback fallback charset in case the charset object for the named charset is not available or `charsetName` is not a legal charset name. May be `null`
   * @return A charset object for the named charset, or `fallback` in case the charset object for the named charset is not available or `charsetName` is not a legal charset name
   * @throws IllegalArgumentException If the given `charsetName` is `null`
   */
  public static Charset forName(String charsetName, Charset fallback);

  /**
   * Constructs a sorted map from canonical charset names to charset objects.
   * @return An immutable, case-insensitive map from canonical charset names to charset objects
   */
  public static SortedMap<String, Charset> availableCharsets();

  /**
   * Returns the default charset of this Java virtual machine.
   * @return A charset object for the default charset
   */
  public static Charset defaultCharset();

  /**
   * Returns this charset's canonical name.
   * @return The canonical name of this charset
   */
  public String name();

  /**
   * Returns a set containing this charset's aliases.
   * @return An immutable set of this charset's aliases
   */
  public Set<String> aliases();

  /**
   * Returns this charset's human-readable name for the default locale.
   * @return The display name of this charset in the default locale
   */
  public String displayName();

  /**
   * Tells whether or not this charset is registered in the IANA Charset Registry.
   * @return `true` if, and only if, this charset is known by its implementor to be registered with the IANA
   */
  public boolean isRegistered();

  /**
   * Returns this charset's human-readable name for the given locale.
   * @param locale The locale for which the display name is to be retrieved
   * @return The display name of this charset in the given locale
   */
  public String displayName(Locale locale);

  /**
   * Tells whether or not this charset contains the given charset.
   * @param cs The given charset
   * @return `true` if the given charset is contained in this charset
   */
  public boolean contains(Charset cs);

  /**
   * Constructs a new decoder for this charset.
   * @return A new decoder for this charset
   */
  public CharsetDecoder newDecoder();

  /**
   * Constructs a new encoder for this charset.
   * @return A new encoder for this charset
   * @throws UnsupportedOperationException If this charset does not support encoding
   */
  public CharsetEncoder newEncoder();

  /**
   * Tells whether or not this charset supports encoding.
   * @return `true` if, and only if, this charset supports encoding
   */
  public boolean canEncode();

  /**
   * Convenience method that decodes bytes in this charset into Unicode characters.
   * @param bb The byte buffer to be decoded
   * @return A char buffer containing the decoded characters
   */
  public CharBuffer decode(ByteBuffer bb);

  /**
   * Convenience method that encodes Unicode characters into bytes in this charset.
   * @param cb The char buffer to be encoded
   * @return A byte buffer containing the encoded characters
   */
  public ByteBuffer encode(CharBuffer cb);

  /**
   * Convenience method that encodes a string into bytes in this charset.
   * @param str The string to be encoded
   * @return A byte buffer containing the encoded characters
   */
  public ByteBuffer encode(String str);

  /**
   * Compares this charset to another.
   * @param that The charset to which this charset is to be compared
   * @return A negative integer, zero, or a positive integer as this charset is less than, equal to, or greater than the specified charset
   */
  public int compareTo(Charset that);

  /**
   * Returns the hashcode for this charset.
   */
  public int hashCode();

  /**
   * Tells whether or not this object is equal to another.
   * @return `true` if, and only if, this charset is equal to the given object
   */
  public boolean equals(Object ob);

  /**
   * Returns a string describing this charset.
   */
  public String toString();
}
