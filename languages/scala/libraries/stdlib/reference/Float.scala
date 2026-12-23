import scala.Float

/** Members of `scala.Float` from the Scala standard library. */
class Float {

  /** Transform a value type into a boxed reference type. */
  def box(x: Float): java.lang.Float

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Float. */
  def unbox(x: java.lang.Object): Float

}
