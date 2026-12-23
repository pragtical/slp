import scala.Byte

/** Members of `scala.Byte` from the Scala standard library. */
class Byte {

  /** Transform a value type into a boxed reference type. */
  def box(x: Byte): java.lang.Byte

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a java.lang.Byte. */
  def unbox(x: java.lang.Object): Byte

}
