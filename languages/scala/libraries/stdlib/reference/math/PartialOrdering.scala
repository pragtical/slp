import scala.math.PartialOrdering

/** Members of `scala.math.PartialOrdering` from the Scala standard library. */
class PartialOrdering {

  /** Result of comparing `x` with operand `y`. Returns `None` if operands are not comparable. If operands are comparable, returns `Some(r)` where - `r < 0` iff `x < y` - `r == 0` iff `x == y` - `r > 0` iff `x > y` */
  def tryCompare(x: T, y: T): Option[Int]

  /** Returns `true` iff `x` comes before `y` in the ordering. */
  def lteq(x: T, y: T): Boolean

  /** Returns `true` iff `y` comes before `x` in the ordering. */
  def gteq(x: T, y: T): Boolean

  /** Returns `true` iff `x` comes before `y` in the ordering and is not the same as `y`. */
  def lt(x: T, y: T): Boolean

  /** Returns `true` iff `y` comes before `x` in the ordering and is not the same as `x`. */
  def gt(x: T, y: T): Boolean

  /** Returns `true` iff `x` is equivalent to `y` in the ordering. */
  def equiv(x: T, y: T): Boolean

}
