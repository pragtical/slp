import scala.jdk.OptionConverters

/** Members of `scala.jdk.OptionConverters` from the Scala standard library. */
class OptionConverters {

  /** Convert a Java `Optional` to a Scala `Option` */
  def toScala(): Option[A]

  /** Convert a generic Java `Optional` to a specialized variant */
  def toJavaPrimitive(implicit shape: OptionShape[A, O]): O

  /** Convert a Scala `Option` to a generic Java `Optional` */
  def toJava(): Optional[A]

  /** Convert a Java `OptionalDouble` to a Scala `Option` */
  def toScala(): Option[Double]

  /** Convert a Java `OptionalDouble` to a generic Java `Optional` */
  def toJavaGeneric(): Optional[Double]

  /** Convert a Java `OptionalInt` to a Scala `Option` */
  def toScala(): Option[Int]

  /** Convert a Java `OptionalInt` to a generic Java `Optional` */
  def toJavaGeneric(): Optional[Int]

  /** Convert a Java `OptionalLong` to a Scala `Option` */
  def toScala(): Option[Long]

  /** Convert a Java `OptionalLong` to a generic Java `Optional` */
  def toJavaGeneric(): Optional[Long]

}
