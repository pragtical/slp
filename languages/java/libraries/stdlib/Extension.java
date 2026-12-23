import java.security.cert.Extension;

/**
 * This interface represents an X.509 extension.
 */
public interface Extension {

  /**
   * Gets the extensions's object identifier.
   * @return the object identifier as a String
   */
  public String getId();

  /**
   * Gets the extension's criticality setting.
   * @return true if this is a critical extension.
   */
  public boolean isCritical();

  /**
   * Gets the extensions's DER-encoded value.
   * @return a copy of the extension's value, or `null` if no extension value is present.
   */
  public byte[] getValue();

  /**
   * Generates the extension's DER encoding and writes it to the output stream.
   * @param out the output stream
   * @throws IOException on encoding or output error.
   * @throws NullPointerException if `out` is `null`.
   */
  public void encode(OutputStream out);
}
