import scala.collection.generic.IsMap

/** Members of `scala.collection.generic.IsMap` from the Scala standard library. */
class IsMap {

  /** A conversion from the type `Repr` to `MapOps[K, V, Iterable, C]` */
  def apply(c: Repr): MapOps[K, V, Tupled[Iterable]#Ap, C]

}
