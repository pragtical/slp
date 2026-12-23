import groovy.util.function.FloatUnaryOperator;

/** Use `groovy.util.function.FloatUnaryOperator` to access these members. */
class FloatUnaryOperator {

  /** Creates a "forward" composed operator that first applies this operator to its input, and then applies the after operator to the result. */
  FloatUnaryOperator andThen(FloatUnaryOperator after);

  /** Applies this operator. */
  float applyAsFloat(float operand);

  /** Creates a "backward" composed operator that first applies the before operator to its input, and then applies this operator to the result. */
  FloatUnaryOperator compose(FloatUnaryOperator before);

  /** Returns the identity float unary operator. */
  static FloatUnaryOperator identity();

}
