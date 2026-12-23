import scala.jdk.javaapi.DurationConverters

/** Members of `scala.jdk.javaapi.DurationConverters` from the Scala standard library. */
class DurationConverters {

  /** Convert a Java duration to a Scala duration. If the nanosecond part of the Java duration is zero, the returned duration will have a time unit of seconds. If there is a nanoseconds part, the Scala duration will have a time unit of nanoseconds. */
  def toScala(duration: JDuration): FiniteDuration

  /** Convert a Scala `FiniteDuration` to a Java duration. Note that the Scala duration keeps the time unit it was created with, while a Java duration always is a pair of seconds and nanos, so the unit it lost. */
  def toJava(duration: FiniteDuration): JDuration

}
