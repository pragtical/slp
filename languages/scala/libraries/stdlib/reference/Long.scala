import scala.Long

/** Members of `scala.Long` from the Scala standard library. */
class Long {

  /** Transform a value type into a boxed reference type. */
  def box(x: Long): java.lang.Long

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Long. */
  def unbox(x: java.lang.Object): Long

}
