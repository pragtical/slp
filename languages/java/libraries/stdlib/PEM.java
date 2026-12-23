import java.security.PEM;

/**
 * A `BinaryEncodable` representing a Privacy-Enhanced Mail (PEM) structure composed of a type identifier, Base64-encoded content, and optional leading data that precedes the PEM header.
 */
public class PEM extends BinaryEncodable {

  /**
   * Creates a `PEM` instance with the specified type, Base64-encoded content string, and leading data byte array.
   * @param type the PEM type identifier; must not contain PEM encapsulation syntax
   * @param base64Content the Base64-encoded content, excluding the PEM header and footer
   * @param leadingData data that precedes the PEM header. This array is defensively copied.
   * @throws IllegalArgumentException if `type` contains PEM encapsulation syntax
   * @throws NullPointerException if any parameter is `null`
   */
  public PEM(String type, String base64Content, byte[] leadingData);

  /**
   * Creates a `PEM` instance with the specified type and Base64-encoded content string.
   * @param type the PEM type identifier; must not contain PEM encapsulation syntax
   * @param base64Content the Base64-encoded content, excluding the PEM header and footer
   * @throws IllegalArgumentException if `type` contains PEM encapsulation syntax
   * @throws NullPointerException if any parameter is `null`
   */
  public PEM(String type, String base64Content);

  /**
   * Creates a `PEM` instance with the specified type and Base64-encoded content and leading data as byte arrays.
   * @param type the PEM type identifier; must not contain PEM encapsulation syntax
   * @param base64Content the Base64-encoded content, excluding the PEM header and footer. This array is defensively copied.
   * @param leadingData data that precedes the PEM header. This array is defensively copied.
   * @throws IllegalArgumentException if `type` contains PEM encapsulation syntax
   * @throws NullPointerException if any parameter is `null`
   */
  public PEM(String type, byte[] base64Content, byte[] leadingData);

  /**
   * Creates a `PEM` instance with the specified type and Base64-encoded content byte array.
   * @param type the PEM type identifier; must not contain PEM encapsulation syntax
   * @param base64Content the Base64-encoded content, excluding the PEM header and footer. This array is defensively copied.
   * @throws IllegalArgumentException if `type` contains PEM encapsulation syntax
   * @throws NullPointerException if any parameter is `null`
   */
  public PEM(String type, byte[] base64Content);

  /**
   * Returns the PEM type identifier.
   * @return the PEM type identifier
   */
  public String type();

  /**
   * Returns the leading data that preceded the PEM header in the decoded input.
   * @return a newly-allocated byte array containing leading data, or `null` if no leading data is present
   */
  public byte[] leadingData();

  /**
   * Returns the Base64-encoded content.
   * @return a newly-allocated byte array containing the Base64 content
   */
  public byte[] content();

  /**
   * Returns the Base64-decoded content as a byte array, using `Base64#getMimeDecoder()`.
   * @return a newly-allocated byte array containing the decoded content
   * @throws IllegalArgumentException if decoding fails
   */
  public byte[] decode();

  /**
   * Returns a PEM string representation of this object, using `type` for the header and footer lines and `content` for the Base64 body.
   * @return the PEM-formatted string
   */
  public String toString();
}
