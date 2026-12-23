import java.util.function.UnaryOperator;

/**
 * Represents an operation on a single operand that produces a result of the same type as its operand.
 */
public interface UnaryOperator extends Function {

  /**
   * Returns a unary operator that always returns its input argument.
   * @return a unary operator that always returns its input argument
   */
  public static UnaryOperator<T> identity();
}
