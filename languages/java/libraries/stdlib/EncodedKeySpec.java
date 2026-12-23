import java.security.spec.EncodedKeySpec;

/**
 * This class represents a public or private key in encoded format.
 */
public class EncodedKeySpec extends KeySpec {

  /**
   * Returns the name of the algorithm of the encoded key.
   * @return the name of the algorithm, or null if not specified
   */
  public String getAlgorithm();

  /**
   * Returns the encoded key.
   * @return the encoded key. Returns a new array each time this method is called.
   */
  public byte[] getEncoded();

  /**
   * Returns the name of the encoding format associated with this key specification.
   * @return a string representation of the encoding format.
   */
  public String getFormat();
}
