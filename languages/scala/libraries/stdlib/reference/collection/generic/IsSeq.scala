import scala.collection.generic.IsSeq

/** Members of `scala.collection.generic.IsSeq` from the Scala standard library. */
class IsSeq {

  /** A conversion from the type `Repr` to `SeqOps[A, Iterable, C]` */
  def apply(coll: Repr): SeqOps[A, Iterable, C]

}
