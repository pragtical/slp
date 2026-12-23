import scala.collection.immutable.ListMap

/** Members of `scala.collection.immutable.ListMap` from the Scala standard library. */
class ListMap {

  /** Returns a new ListMap builder */
  def newBuilder(): ReusableBuilder[(K, V), ListMap[K, V]]

}
