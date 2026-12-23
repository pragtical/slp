import scala.Short

/** Members of `scala.Short` from the Scala standard library. */
class Short {

  /** Transform a value type into a boxed reference type. */
  def box(x: Short): java.lang.Short

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Short. */
  def unbox(x: java.lang.Object): Short

}
