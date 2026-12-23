import java.util.function.LongUnaryOperator;

/**
 * Represents an operation on a single `long`-valued operand that produces a `long`-valued result.
 */
public interface LongUnaryOperator {

  /**
   * Applies this operator to the given operand.
   * @param operand the operand
   * @return the operator result
   */
  public long applyAsLong(long operand);

  /**
   * Returns a composed operator that first applies the `before` operator to its input, and then applies this operator to the result.
   * @param before the operator to apply before this operator is applied
   * @return a composed operator that first applies the `before` operator and then applies this operator
   * @throws NullPointerException if before is null
   */
  public LongUnaryOperator compose(LongUnaryOperator before);

  /**
   * Returns a composed operator that first applies this operator to its input, and then applies the `after` operator to the result.
   * @param after the operator to apply after this operator is applied
   * @return a composed operator that first applies this operator and then applies the `after` operator
   * @throws NullPointerException if after is null
   */
  public LongUnaryOperator andThen(LongUnaryOperator after);

  /**
   * Returns a unary operator that always returns its input argument.
   * @return a unary operator that always returns its input argument
   */
  public static LongUnaryOperator identity();
}
