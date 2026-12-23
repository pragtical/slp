import java.security.PKCS12Attribute;

/**
 * An attribute associated with a PKCS12 keystore entry.
 */
public class PKCS12Attribute extends KeyStore, Entry, Attribute {

  /**
   * Constructs a PKCS12 attribute from its name and value.
   * @param name the attribute's identifier
   * @param value the attribute's value
   * @throws NullPointerException if `name` or `value` is `null`
   * @throws IllegalArgumentException if `name` or `value` is incorrectly formatted
   */
  public PKCS12Attribute(String name, String value);

  /**
   * Constructs a PKCS12 attribute from its ASN.1 DER encoding.
   * @param encoded the attribute's ASN.1 DER encoding. It is cloned to prevent subsequent modification.
   * @throws NullPointerException if `encoded` is `null`
   * @throws IllegalArgumentException if `encoded` is incorrectly formatted
   */
  public PKCS12Attribute(byte[] encoded);

  /**
   * Returns the attribute's ASN.1 Object Identifier represented as a list of dot-separated integers.
   * @return the attribute's identifier
   */
  public String getName();

  /**
   * Returns the attribute's ASN.1 DER-encoded value as a string.
   * @return the attribute value's string encoding
   */
  public String getValue();

  /**
   * Returns the attribute's ASN.1 DER encoding.
   * @return a clone of the attribute's DER encoding
   */
  public byte[] getEncoded();

  /**
   * Compares this `PKCS12Attribute` and a specified object for equality.
   * @param obj the comparison object
   * @return true if `obj` is a `PKCS12Attribute` and their DER encodings are equal.
   */
  public boolean equals(Object obj);

  /**
   * Returns the hashcode for this `PKCS12Attribute`.
   */
  public int hashCode();

  /**
   * Returns a string representation of this `PKCS12Attribute`.
   * @return a name/value pair separated by an 'equals' symbol
   */
  public String toString();
}
