import scala.concurrent.duration.Deadline

/** Members of `scala.concurrent.duration.Deadline` from the Scala standard library. */
class Deadline {

  /** Calculates time difference between this duration and now; the result is negative if the deadline has passed. */
  def timeLeft(): FiniteDuration

  /** Determines whether the deadline still lies in the future at the point where this method is called. */
  def hasTimeLeft(): Boolean

  /** Determines whether the deadline lies in the past at the point where this method is called. */
  def isOverdue(): Boolean

  /** The natural ordering for deadline is determined by the natural order of the underlying (finite) duration. */
  def compare(other: Deadline): Int

  /** Constructs a deadline due exactly at the point where this method is called. Useful for then advancing it to obtain a future deadline, or for sampling the current time exactly once and then comparing it to multiple deadlines (using subtraction). */
  def now(): Deadline

}
