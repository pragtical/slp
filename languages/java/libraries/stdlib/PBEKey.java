import javax.crypto.interfaces.PBEKey;

/**
 * The interface to a PBE key.
 */
public interface PBEKey extends SecretKey {

  /**
   * The class fingerprint that is set to indicate serialization compatibility since J2SE 1.4.
   */
  public static final long serialVersionUID;

  /**
   * Returns the password.
   * @return the password.
   */
  public char[] getPassword();

  /**
   * Returns the salt or null if not specified.
   * @return the salt.
   */
  public byte[] getSalt();

  /**
   * Returns the iteration count or 0 if not specified.
   * @return the iteration count.
   */
  public int getIterationCount();
}
