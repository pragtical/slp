import java.security.spec.ECField;

/**
 * This interface represents an elliptic curve (EC) finite field.
 */
public interface ECField {

  /**
   * Returns the field size in bits.
   * @return the field size in bits.
   */
  public int getFieldSize();
}
