import javax.security.auth.x500.X500Principal;

/**
 * This class represents an X.500 `Principal`.
 */
public class X500Principal extends Principal, Serializable {

  /**
   * RFC 1779 String format of Distinguished Names.
   */
  public static final String RFC1779;

  /**
   * RFC 2253 String format of Distinguished Names.
   */
  public static final String RFC2253;

  /**
   * Canonical String format of Distinguished Names.
   */
  public static final String CANONICAL;

  /**
   * Creates an `X500Principal` from a string representation of an X.500 distinguished name (ex: "CN=Duke, OU=JavaSoft, O=Sun Microsystems, C=US").
   * @param name an X.500 distinguished name in RFC 1779 or RFC 2253 format
   * @throws NullPointerException if the `name` is `null`
   * @throws IllegalArgumentException if the `name` is improperly specified
   */
  public X500Principal(String name);

  /**
   * Creates an `X500Principal` from a string representation of an X.500 distinguished name (ex: "CN=Duke, OU=JavaSoft, O=Sun Microsystems, C=US").
   * @param name an X.500 distinguished name in RFC 1779 or RFC 2253 format
   * @param keywordMap an attribute type keyword map, where each key is a keyword String that maps to a corresponding object identifier in String form (a sequence of nonnegative integers separated by periods). The map may be empty but never `null`.
   * @throws NullPointerException if `name` or `keywordMap` is `null`
   * @throws IllegalArgumentException if the `name` is improperly specified or a keyword in the `name` maps to an OID that is not in the correct form
   */
  public X500Principal(String name, Map<String, String> keywordMap);

  /**
   * Creates an `X500Principal` from a distinguished name in ASN.1 DER encoded form.
   * @param name a byte array containing the distinguished name in ASN.1 DER encoded form
   * @throws IllegalArgumentException if an encoding error occurs (incorrect form for DN)
   */
  public X500Principal(byte[] name);

  /**
   * Creates an `X500Principal` from an `InputStream` containing the distinguished name in ASN.1 DER encoded form.
   * @param is an `InputStream` containing the distinguished name in ASN.1 DER encoded form
   * @throws NullPointerException if the `InputStream` is `null`
   * @throws IllegalArgumentException if an encoding error occurs (incorrect form for DN)
   */
  public X500Principal(InputStream is);

  /**
   * Returns a string representation of the X.500 distinguished name using the format defined in RFC 2253.
   * @return the distinguished name of this `X500Principal`
   */
  public String getName();

  /**
   * Returns a string representation of the X.500 distinguished name using the specified format.
   * @param format the format to use
   * @return a string representation of this `X500Principal` using the specified format
   * @throws IllegalArgumentException if the specified format is invalid or null
   */
  public String getName(String format);

  /**
   * Returns a string representation of the X.500 distinguished name using the specified format.
   * @param format the format to use
   * @param oidMap an OID map, where each key is an object identifier in String form (a sequence of nonnegative integers separated by periods) that maps to a corresponding attribute type keyword String. The map may be empty but never `null`.
   * @return a string representation of this `X500Principal` using the specified format
   * @throws IllegalArgumentException if the specified format is invalid, null, or an OID in the name maps to an improperly specified keyword
   * @throws NullPointerException if `oidMap` is `null`
   */
  public String getName(String format, Map<String, String> oidMap);

  /**
   * Returns the distinguished name in ASN.1 DER encoded form.
   * @return a byte array containing the distinguished name in ASN.1 DER encoded form
   */
  public byte[] getEncoded();

  /**
   * Return a user-friendly string representation of this `X500Principal`.
   * @return a string representation of this `X500Principal`
   */
  public String toString();

  /**
   * Compares the specified `Object` with this `X500Principal` for equality.
   * @param o Object to be compared for equality with this `X500Principal`
   * @return `true` if the specified `Object` is equal to this `X500Principal`, `false` otherwise
   */
  public boolean equals(Object o);

  /**
   * Returns a hash code for this `X500Principal`.
   */
  public int hashCode();
}
