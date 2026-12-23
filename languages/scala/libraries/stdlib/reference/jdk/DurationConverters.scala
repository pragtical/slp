import scala.jdk.DurationConverters

/** Members of `scala.jdk.DurationConverters` from the Scala standard library. */
class DurationConverters {

  /** Convert a Java duration to a Scala duration, see `javaapi.DurationConverters.toScala`. */
  def toScala(): FiniteDuration

  /** Convert a Scala duration to a Java duration, see `javaapi.DurationConverters.toJava`. */
  def toJava(): JDuration

}
