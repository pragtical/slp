import scala.Char

/** Members of `scala.Char` from the Scala standard library. */
class Char {

  /** Transform a value type into a boxed reference type. */
  def box(x: Char): java.lang.Character

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Character. */
  def unbox(x: java.lang.Object): Char

}
