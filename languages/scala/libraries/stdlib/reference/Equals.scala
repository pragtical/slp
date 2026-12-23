import scala.Equals

/** Members of `scala.Equals` from the Scala standard library. */
class Equals {

  /** Checks whether this instance can possibly equal `that`. */
  def canEqual(that: Any): Boolean

  /** Checks whether this instance is equal to `that`. This universal equality method is defined in `AnyRef`. */
  def equals(that: Any): Boolean

}
