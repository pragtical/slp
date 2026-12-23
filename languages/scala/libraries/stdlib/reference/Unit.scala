import scala.Unit

/** Members of `scala.Unit` from the Scala standard library. */
class Unit {

  /** Transform a value type into a boxed reference type. */
  def box(x: Unit): scala.runtime.BoxedUnit

  /** Transform a boxed type into a value type. Note that this method is not typesafe: it accepts any Object, but will throw an exception if the argument is not a scala.runtime.BoxedUnit. */
  def unbox(x: java.lang.Object): Unit

}
