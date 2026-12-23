import scala.jdk.OptionShape

/** Members of `scala.jdk.OptionShape` from the Scala standard library. */
class OptionShape {

  /** Converts from `Optional` to the specialized variant `O` */
  def fromJava(o: Optional[A]): O

  /** Converts from `Option` to the specialized variant `O` */
  def fromScala(o: Option[A]): O

}
