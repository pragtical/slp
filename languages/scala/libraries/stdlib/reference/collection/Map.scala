import scala.collection.Map

/** Members of `scala.collection.Map` from the Scala standard library. */
class Map {

  /** Equality of maps is implemented using the lookup method `get`. This method returns `true` if - the argument `o` is a `Map`, - the two maps have the same `size`, and - for every `(key, value)` pair in this map, `other.get(key) == Some(value)`. */
  def equals(o: Any): Boolean

  /** Returns a `Stepper` for the keys of this map. See method `stepper`. */
  def keyStepper(implicit shape: StepperShape[K, S]): S

  /** Returns a `Stepper` for the values of this map. See method `stepper`. */
  def valueStepper(implicit shape: StepperShape[V, S]): S

  /** The companion object of this map, providing various factory methods. */
  def mapFactory(): MapFactory[CC]

  /** Optionally returns the value associated with a key. */
  def get(key: K): Option[V]

  /** Returns the value associated with a key, or a default value if the key is not contained in the map. @param key the key. @param default a computation that yields a default value in case no binding for `key` is found in the map. @tparam V1 the result type of the default computation. @return the value associated with `key` if it exists, otherwise the result of the `default` computation. */
  def getOrElse(key: K, default: => V1): V1

  /** A set representing the keys contained by this map. */
  def keySet(): Set[K]

  /** Collects all values of this map in an iterable collection. */
  def values(): Iterable[V]

  /** An `Iterator` of the keys contained by this map. */
  def keysIterator(): Iterator[K]

  /** Creates an iterator for all values in this map. */
  def valuesIterator(): Iterator[V]

  /** Applies `f` to each key/value pair for its side effects Note: [U] parameter needed to help scalac's type inference. */
  def foreachEntry(f: (K, V) => U): Unit

  /** Tests whether this map contains a binding for a key. */
  def contains(key: K): Boolean

  /** Tests whether this map contains a binding for a key. This method, which implements an abstract method of trait `PartialFunction`, is equivalent to `contains`. */
  def isDefinedAt(key: K): Boolean

  /** Builds a new map by applying a function to all elements of this Map. */
  def map(f: ((K, V)) => (K2, V2)): CC[K2, V2]

  /** Builds a new collection by applying a partial function to all elements of this Map on which the function is defined. */
  def collect(pf: PartialFunction[(K, V), (K2, V2)]): CC[K2, V2]

  /** Builds a new map by applying a function to all elements of this Map and using the elements of the resulting collections. */
  def flatMap(f: ((K, V)) => IterableOnce[(K2, V2)]): CC[K2, V2]

  /** Returns a new Map containing the elements from the left hand operand followed by the elements from the right hand operand. The element type of the Map is the most specific superclass encompassing the element types of the two operands. */
  def concat(suffix: collection.IterableOnce[(K, V2)]): CC[K, V2]

}
