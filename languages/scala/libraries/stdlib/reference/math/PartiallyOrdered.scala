import scala.math.PartiallyOrdered

/** Members of `scala.math.PartiallyOrdered` from the Scala standard library. */
class PartiallyOrdered {

  /** Result of comparing `'''this'''` with operand `that`. Returns `None` if operands are not comparable. If operands are comparable, returns `Some(x)` where - `x < 0` iff `'''this''' &lt; that` - `x == 0` iff `'''this''' == that` - `x > 0` iff `'''this''' &gt; that` */
  def tryCompareTo(that: B): Option[Int]

}
