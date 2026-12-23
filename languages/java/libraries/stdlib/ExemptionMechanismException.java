import javax.crypto.ExemptionMechanismException;

/**
 * This is the generic ExemptionMechanism exception.
 */
public class ExemptionMechanismException extends GeneralSecurityException {

  /**
   * Constructs an `ExemptionMechanismException` with no detailed message.
   */
  public ExemptionMechanismException();

  /**
   * Constructs an `ExemptionMechanismException` with the specified detailed message.
   * @param msg the detailed message.
   */
  public ExemptionMechanismException(String msg);
}
