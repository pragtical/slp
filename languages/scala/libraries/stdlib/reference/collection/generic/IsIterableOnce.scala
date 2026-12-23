import scala.collection.generic.IsIterableOnce

/** Members of `scala.collection.generic.IsIterableOnce` from the Scala standard library. */
class IsIterableOnce {

  /** A conversion from the representation type `Repr` to a `IterableOnce[A]`. */
  def apply(coll: Repr): IterableOnce[A]

}
