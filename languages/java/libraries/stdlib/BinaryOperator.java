import java.util.function.BinaryOperator;

/**
 * Represents an operation upon two operands of the same type, producing a result of the same type as the operands.
 */
public interface BinaryOperator extends BiFunction {

  /**
   * Returns a `BinaryOperator` which returns the lesser of two elements according to the specified `Comparator`.
   * @param comparator a `Comparator` for comparing the two values
   * @return a `BinaryOperator` which returns the lesser of its operands, according to the supplied `Comparator`
   * @throws NullPointerException if the argument is null
   */
  public static BinaryOperator<T> minBy(Comparator<? super T> comparator);

  /**
   * Returns a `BinaryOperator` which returns the greater of two elements according to the specified `Comparator`.
   * @param comparator a `Comparator` for comparing the two values
   * @return a `BinaryOperator` which returns the greater of its operands, according to the supplied `Comparator`
   * @throws NullPointerException if the argument is null
   */
  public static BinaryOperator<T> maxBy(Comparator<? super T> comparator);
}
