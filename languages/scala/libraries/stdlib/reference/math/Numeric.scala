import scala.math.Numeric

/** Members of `scala.math.Numeric` from the Scala standard library. */
class Numeric {

  /** These implicits create conversions from a value for which an implicit Numeric exists to the inner class which creates infix operations. Once imported, you can write methods as follows: {{{ def plus[T: Numeric](x: T, y: T) = x + y }}} */
  def infixNumericOps(x: T)(implicit num: Numeric[T]): Numeric[T]#NumericOps

}
