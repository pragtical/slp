import scala.collection.mutable.AnyRefMap

/** Members of `scala.collection.mutable.AnyRefMap` from the Scala standard library. */
class AnyRefMap {

  /** Retrieves the value associated with a key, or the default for that type if none exists (null for AnyRef, 0 for floats and integers). */
  def getOrNull(key: K): V

  /** Retrieves the value associated with a key. If the key does not exist in the map, the `defaultEntry` for that key will be returned instead; an exception will be thrown if no `defaultEntry` was supplied. */
  def apply(key: K): V

  /** Defers to defaultEntry to find a default value for the key. Throws an exception if no other default behavior was specified. */
  def default(key: K): V

  /** Repacks the contents of this `AnyRefMap` for maximum efficiency of lookup. */
  def repack(): Unit

  /** Updates the map to include a new key-value pair. */
  def update(key: K, value: V): Unit

  /** Adds a new key/value pair to this map and returns the map. */
  def addOne(key: K, value: V): this.type

  /** Applies a function to all keys of this map. */
  def foreachKey(f: K => A): Unit

  /** Applies a function to all values of this map. */
  def foreachValue(f: V => A): Unit

  /** Creates a new `AnyRefMap` with different values. Unlike `mapValues`, this method generates a new collection immediately. */
  def mapValuesNow(f: V => V1): AnyRefMap[K, V1]

  /** Applies a transformation function to all values stored in this map. Note: the default, if any, is not transformed. */
  def transformValuesInPlace(f: V => V): this.type

  /** An overload of `map` which produces an `AnyRefMap`. */
  def map(f: ((K, V)) => (K2, V2))(implicit dummy: DummyImplicit): AnyRefMap[K2, V2]

  /** An overload of `flatMap` which produces an `AnyRefMap`. */
  def flatMap(f: ((K, V)) => IterableOnce[(K2, V2)])(implicit dummy: DummyImplicit): AnyRefMap[K2, V2]

  /** An overload of `collect` which produces an `AnyRefMap`. */
  def collect(pf: PartialFunction[(K, V), (K2, V2)])(implicit dummy: DummyImplicit): AnyRefMap[K2, V2]

  /** Creates a new `AnyRefMap` with zero or more key/value pairs. */
  def apply(elems: (K, V)*): AnyRefMap[K, V]

  /** Creates a new empty `AnyRefMap`. */
  def empty(): AnyRefMap[K, V]

  /** Creates a new empty `AnyRefMap` with the supplied default */
  def withDefault(default: K => V): AnyRefMap[K, V]

  /** Creates a new `AnyRefMap` from an existing source collection. A source collection which is already an `AnyRefMap` gets cloned. */
  def from(source: IterableOnce[(K, V)]): AnyRefMap[K, V]

  /** Creates a new `AnyRefMap` from arrays of keys and values. Equivalent to but more efficient than `AnyRefMap((keys zip values): _*)`. */
  def fromZip(keys: Array[K], values: Array[V]): AnyRefMap[K, V]

  /** Creates a new `AnyRefMap` from keys and values. Equivalent to but more efficient than `AnyRefMap((keys zip values): _*)`. */
  def fromZip(keys: Iterable[K], values: Iterable[V]): AnyRefMap[K, V]

}
