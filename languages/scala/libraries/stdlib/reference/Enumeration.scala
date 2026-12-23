import scala.Enumeration

/** Members of `scala.Enumeration` from the Scala standard library. */
class Enumeration {

  /** The name of this enumeration. */
  def toString(): String

  /** The values of this enumeration as a set. */
  def values(): ValueSet

  /** The value of this enumeration with given id `x`. */
  def apply(x: Int): Value

  /** Returns a `Value` from this `Enumeration` whose name matches the argument `s`. The names are determined automatically via reflection. */
  def withName(s: String): Value

  /** the id and bit location of this enumeration value. */
  def id(): Int

  /** Creates a bit mask for the zero-adjusted ids in this set as a new array of longs. */
  def toBitMask(): Array[Long]

  /** A value set containing all the values for the zero-adjusted ids corresponding to the bits in an array. */
  def fromBitMask(elems: Array[Long]): ValueSet

  /** A builder object for value sets. */
  def newBuilder(): mutable.Builder[Value, ValueSet]

}
