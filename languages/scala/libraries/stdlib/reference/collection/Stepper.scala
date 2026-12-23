import scala.collection.Stepper

/** Members of `scala.collection.Stepper` from the Scala standard library. */
class Stepper {

  /** Checks if there's an element available. */
  def hasStep(): Boolean

  /** Returns the next element and advances the stepper */
  def nextStep(): A

  /** Splits this stepper, if applicable. The elements of the current Stepper are split up between the resulting Stepper and the current stepper. */
  def trySplit(): Stepper[A]

  /** Returns an estimate of the number of elements of this Stepper, or `Long.MaxValue`. See method `estimateSize` in `java.util.Spliterator`. */
  def estimateSize(): Long

  /** Returns a set of characteristics of this Stepper and its elements. See method `characteristics` in `java.util.Spliterator`. */
  def characteristics(): Int

  /** Returns a `java.util.Spliterator` corresponding to this Stepper. */
  def spliterator(): Spliterator[_]

  /** Returns a Java `java.util.Iterator` corresponding to this Stepper. */
  def javaIterator(): JIterator[_]

  /** Returns an `Iterator` corresponding to this Stepper. Note that Iterators corresponding to primitive Steppers box the elements. */
  def iterator(): Iterator[A]

}
