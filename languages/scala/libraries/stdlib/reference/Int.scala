import scala.Int

/** Members of `scala.Int` from the Scala standard library. */
class Int {

  /** Transform a value type into a boxed reference type. */
  def box(x: Int): java.lang.Integer

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Integer. */
  def unbox(x: java.lang.Object): Int

}
