import scala.collection.mutable.IndexedSeq

/** Members of `scala.collection.mutable.IndexedSeq` from the Scala standard library. */
class IndexedSeq {

  /** Modifies this IndexedSeq by applying a function to all elements of this IndexedSeq. */
  def mapInPlace(f: A => A): this.type

  /** Sorts this IndexedSeq in place according to an `Ordering`. */
  def sortInPlace()(implicit ord: Ordering[B]): this.type

  /** Sorts this IndexedSeq in place according to a comparison function. */
  def sortInPlaceWith(lt: (A, A) => Boolean): this.type

  /** Sorts this IndexedSeq in place according to the Ordering which results from transforming an implicitly given Ordering with a transformation function. */
  def sortInPlaceBy(f: A => B)(implicit ord: Ordering[B]): this.type

}
