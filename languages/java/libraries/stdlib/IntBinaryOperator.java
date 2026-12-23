import java.util.function.IntBinaryOperator;

/**
 * Represents an operation upon two `int`-valued operands and producing an `int`-valued result.
 */
public interface IntBinaryOperator {

  /**
   * Applies this operator to the given operands.
   * @param left the first operand
   * @param right the second operand
   * @return the operator result
   */
  public int applyAsInt(int left, int right);
}
