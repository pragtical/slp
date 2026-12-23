import java.security.KeyRep;

/**
 * Standardized representation for serialized Key objects.
 */
public class KeyRep extends Serializable {

  /**
   * Construct the alternate Key class.
   * @param type either one of Type.SECRET, Type.PUBLIC, or Type.PRIVATE
   * @param algorithm the algorithm returned from `Key.getAlgorithm()`
   * @param format the encoding format returned from `Key.getFormat()`
   * @param encoded the encoded bytes returned from `Key.getEncoded()`
   * @throws NullPointerException if type is `null`, if algorithm is `null`, if format is `null`, or if encoded is `null`
   */
  public KeyRep(Type type, String algorithm, String format, byte[] encoded);
}
