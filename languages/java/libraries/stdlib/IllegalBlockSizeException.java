import javax.crypto.IllegalBlockSizeException;

/**
 * This exception is thrown when the length of data provided to a block cipher is incorrect, i.e., does not match the block size of the cipher.
 */
public class IllegalBlockSizeException extends GeneralSecurityException {

  /**
   * Constructs an `IllegalBlockSizeException` with no detail message.
   */
  public IllegalBlockSizeException();

  /**
   * Constructs an `IllegalBlockSizeException` with the specified detail message.
   * @param msg the detail message.
   */
  public IllegalBlockSizeException(String msg);
}
