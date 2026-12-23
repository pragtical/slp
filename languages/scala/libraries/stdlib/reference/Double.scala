import scala.Double

/** Members of `scala.Double` from the Scala standard library. */
class Double {

  /** Transform a value type into a boxed reference type. */
  def box(x: Double): java.lang.Double

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Double. */
  def unbox(x: java.lang.Object): Double

}
