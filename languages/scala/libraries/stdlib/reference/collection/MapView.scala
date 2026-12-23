import scala.collection.MapView

/** Members of `scala.collection.MapView` from the Scala standard library. */
class MapView {

  /** Creates a view over all values of this map. */
  def values(): Iterable[V]

  /** Filters this map by retaining only keys satisfying a predicate. @param p the predicate used to test keys @return an immutable map consisting only of those key value pairs of this map where the key satisfies the predicate `p`. The resulting map wraps the original map without copying any elements. */
  def filterKeys(p: K => Boolean): MapView[K, V]

  /** Transforms this map by applying a function to every retrieved value. @param f the function used to transform values of this map. @return a map view which maps every key of this map to `f(this(key))`. The resulting map wraps the original map without copying any elements. */
  def mapValues(f: V => W): MapView[K, W]

}
