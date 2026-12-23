import scala.math.Integral

/** Members of `scala.math.Integral` from the Scala standard library. */
class Integral {

  /** The regrettable design of Numeric/Integral/Fractional has them all bumping into one another when searching for this implicit, so they are exiled into their own companions. */
  def infixIntegralOps(x: T)(implicit num: Integral[T]): Integral[T]#IntegralOps

}
