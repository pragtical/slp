import java.util.function.DoubleBinaryOperator;

/**
 * Represents an operation upon two `double`-valued operands and producing a `double`-valued result.
 */
public interface DoubleBinaryOperator {

  /**
   * Applies this operator to the given operands.
   * @param left the first operand
   * @param right the second operand
   * @return the operator result
   */
  public double applyAsDouble(double left, double right);
}
