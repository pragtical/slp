import java.util.function.DoubleUnaryOperator;

/**
 * Represents an operation on a single `double`-valued operand that produces a `double`-valued result.
 */
public interface DoubleUnaryOperator {

  /**
   * Applies this operator to the given operand.
   * @param operand the operand
   * @return the operator result
   */
  public double applyAsDouble(double operand);

  /**
   * Returns a composed operator that first applies the `before` operator to its input, and then applies this operator to the result.
   * @param before the operator to apply before this operator is applied
   * @return a composed operator that first applies the `before` operator and then applies this operator
   * @throws NullPointerException if before is null
   */
  public DoubleUnaryOperator compose(DoubleUnaryOperator before);

  /**
   * Returns a composed operator that first applies this operator to its input, and then applies the `after` operator to the result.
   * @param after the operator to apply after this operator is applied
   * @return a composed operator that first applies this operator and then applies the `after` operator
   * @throws NullPointerException if after is null
   */
  public DoubleUnaryOperator andThen(DoubleUnaryOperator after);

  /**
   * Returns a unary operator that always returns its input argument.
   * @return a unary operator that always returns its input argument
   */
  public static DoubleUnaryOperator identity();
}
