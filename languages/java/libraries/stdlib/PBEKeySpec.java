import javax.crypto.spec.PBEKeySpec;

/**
 * A user-chosen password that can be used with password-based encryption (PBE).
 */
public class PBEKeySpec extends KeySpec {

  /**
   * Constructor that takes a password.
   * @param password the password.
   */
  public PBEKeySpec(char[] password);

  /**
   * Constructor that takes a password, salt, iteration count, and to-be-derived key length for generating PBEKey of variable-key-size PBE ciphers.
   * @param password the password.
   * @param salt the salt.
   * @param iterationCount the iteration count.
   * @param keyLength the to-be-derived key length.
   * @throws NullPointerException if `salt` is null.
   * @throws IllegalArgumentException if `salt` is empty, i.e. 0-length, `iterationCount` or `keyLength` is not positive.
   */
  public PBEKeySpec(char[] password, byte[] salt, int iterationCount, int keyLength);

  /**
   * Constructor that takes a password, salt, iteration count for generating PBEKey of fixed-key-size PBE ciphers.
   * @param password the password.
   * @param salt the salt.
   * @param iterationCount the iteration count.
   * @throws NullPointerException if `salt` is null.
   * @throws IllegalArgumentException if `salt` is empty, i.e. 0-length, or `iterationCount` is not positive.
   */
  public PBEKeySpec(char[] password, byte[] salt, int iterationCount);

  /**
   * Clears the internal copy of the password.
   */
  public void clearPassword();

  /**
   * Returns a copy of the password.
   * @throws IllegalStateException if password has been cleared by calling `clearPassword` method.
   * @return the password.
   */
  public char[] getPassword();

  /**
   * Returns a copy of the salt or null if not specified.
   * @return the salt.
   */
  public byte[] getSalt();

  /**
   * Returns the iteration count or 0 if not specified.
   * @return the iteration count.
   */
  public int getIterationCount();

  /**
   * Returns the to-be-derived key length or 0 if not specified.
   * @return the to-be-derived key length.
   */
  public int getKeyLength();
}
