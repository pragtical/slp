import scala.collection.generic.IsIterable

/** Members of `scala.collection.generic.IsIterable` from the Scala standard library. */
class IsIterable {

  /** A conversion from the type `Repr` to `IterableOps[A, Iterable, C]` */
  def apply(coll: Repr): IterableOps[A, Iterable, C]

}
