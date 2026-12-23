import scala.Boolean

/** Members of `scala.Boolean` from the Scala standard library. */
class Boolean {

  /** Transform a value type into a boxed reference type. */
  def box(x: Boolean): java.lang.Boolean

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Boolean. */
  def unbox(x: java.lang.Object): Boolean

}
