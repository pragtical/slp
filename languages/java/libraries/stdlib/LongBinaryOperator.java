import java.util.function.LongBinaryOperator;

/**
 * Represents an operation upon two `long`-valued operands and producing a `long`-valued result.
 */
public interface LongBinaryOperator {

  /**
   * Applies this operator to the given operands.
   * @param left the first operand
   * @param right the second operand
   * @return the operator result
   */
  public long applyAsLong(long left, long right);
}
