import scala.collection.mutable.OpenHashMap

/** Members of `scala.collection.mutable.OpenHashMap` from the Scala standard library. */
class OpenHashMap {

  /** An iterator over the elements of this map. Use of this iterator follows the same contract for concurrent modification as the `foreach` method. */
  def iterator(): Iterator[(Key, Value)]

  /** Loop over the key, value mappings of this map. */
  def foreach(f : ((Key, Value)) => U): Unit

}
