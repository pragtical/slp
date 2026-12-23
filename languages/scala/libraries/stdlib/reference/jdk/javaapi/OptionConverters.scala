import scala.jdk.javaapi.OptionConverters

/** Members of `scala.jdk.javaapi.OptionConverters` from the Scala standard library. */
class OptionConverters {

  /** Convert a Scala `Option` to a Java `Optional` */
  def toJava(o: Option[A]): Optional[A]

  /** Convert a Scala `Option[java.lang.Double]` to a Java `OptionalDouble` */
  def toJavaOptionalDouble(o: Option[jl.Double]): OptionalDouble

  /** Convert a Scala `Option[java.lang.Integer]` to a Java `OptionalInt` */
  def toJavaOptionalInt(o: Option[jl.Integer]): OptionalInt

  /** Convert a Scala `Option[java.lang.Long]` to a Java `OptionalLong` */
  def toJavaOptionalLong(o: Option[jl.Long]): OptionalLong

  /** Convert a Java `Optional` to a Scala `Option` */
  def toScala(o: Optional[A]): Option[A]

  /** Convert a Java `OptionalDouble` to a Scala `Option[java.lang.Double]` */
  def toScala(o: OptionalDouble): Option[jl.Double]

  /** Convert a Java `OptionalInt` to a Scala `Option[java.lang.Integer]` */
  def toScala(o: OptionalInt): Option[jl.Integer]

  /** Convert a Java `OptionalLong` to a Scala `Option[java.lang.Long]` */
  def toScala(o: OptionalLong): Option[jl.Long]

}
