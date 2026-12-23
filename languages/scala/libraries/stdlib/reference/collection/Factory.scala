import scala.collection.Factory

/** Members of `scala.collection.Factory` from the Scala standard library. */
class Factory {

  /** Use `Factory.fromSpecific(it: IterableOnce[A])` from `scala.collection.Factory`. */
  def fromSpecific(it: IterableOnce[A]): C

  /** Gets a Builder for the collection. For non-strict collection types this will use an intermediate buffer. Building collections with `fromSpecific` is preferred because it can be lazy for lazy collections. */
  def newBuilder(): Builder[A, C]

  /** Creates a target Factory from an existing source collection */
  def from(source: IterableOnce[A]): CC[A]

  /** An empty Factory */
  def empty(): CC[A]

  /** Creates a Factory with the specified elements. */
  def apply(elems: A*): CC[A]

  /** Produces a Factory containing repeated applications of a function to a start value. */
  def iterate(start: A, len: Int)(f: A => A): CC[A]

  /** Produces a Factory that uses a function `f` to produce elements of type `A` and update an internal state of type `S`. */
  def unfold(init: S)(f: S => Option[(A, S)]): CC[A]

  /** Produces a Factory containing a sequence of increasing of integers. */
  def range(start: A, end: A): CC[A]

  /** Produces a Factory containing equally spaced values in some integer interval. @param start the start value of the Factory @param end the end value of the Factory (the first value NOT contained) @param step the difference between successive elements of the Factory (must be positive or negative) @return a Factory with values `start, start + step, ...` up to, but excluding `end` */
  def range(start: A, end: A, step: A): CC[A]

  /** Use `Factory.newBuilder()` from `scala.collection.Factory`. */
  def newBuilder(): Builder[A, CC[A]]

  /** Produces a Factory containing the results of some element computation a number of times. @param n the number of elements contained in the Factory. @param elem the element computation @return A Factory that contains the results of `n` evaluations of `elem`. */
  def fill(n: Int)(elem: => A): CC[A]

  /** Produces a two-dimensional Factory containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param elem the element computation @return A Factory that contains the results of `n1 x n2` evaluations of `elem`. */
  def fill(n1: Int, n2: Int)(elem: => A): CC[CC[A] @uncheckedVariance]

  /** Produces a three-dimensional Factory containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param elem the element computation @return A Factory that contains the results of `n1 x n2 x n3` evaluations of `elem`. */
  def fill(n1: Int, n2: Int, n3: Int)(elem: => A): CC[CC[CC[A]] @uncheckedVariance]

  /** Produces a four-dimensional Factory containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param n4 the number of elements in the 4th dimension @param elem the element computation @return A Factory that contains the results of `n1 x n2 x n3 x n4` evaluations of `elem`. */
  def fill(n1: Int, n2: Int, n3: Int, n4: Int)(elem: => A): CC[CC[CC[CC[A]]] @uncheckedVariance]

  /** Produces a five-dimensional Factory containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param n4 the number of elements in the 4th dimension @param n5 the number of elements in the 5th dimension @param elem the element computation @return A Factory that contains the results of `n1 x n2 x n3 x n4 x n5` evaluations of `elem`. */
  def fill(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int)(elem: => A): CC[CC[CC[CC[CC[A]]]] @uncheckedVariance]

  /** Produces a Factory containing values of a given function over a range of integer values starting from 0. @param n The number of elements in the Factory @param f The function computing element values @return A Factory consisting of elements `f(0), ..., f(n -1)` */
  def tabulate(n: Int)(f: Int => A): CC[A]

  /** Produces a two-dimensional Factory containing values of a given function over ranges of integer values starting from 0. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param f The function computing element values @return A Factory consisting of elements `f(i1, i2)` for `0 <= i1 < n1` and `0 <= i2 < n2`. */
  def tabulate(n1: Int, n2: Int)(f: (Int, Int) => A): CC[CC[A] @uncheckedVariance]

  /** Produces a three-dimensional Factory containing values of a given function over ranges of integer values starting from 0. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param f The function computing element values @return A Factory consisting of elements `f(i1, i2, i3)` for `0 <= i1 < n1`, `0 <= i2 < n2`, and `0 <= i3 < n3`. */
  def tabulate(n1: Int, n2: Int, n3: Int)(f: (Int, Int, Int) => A): CC[CC[CC[A]] @uncheckedVariance]

  /** Produces a four-dimensional Factory containing values of a given function over ranges of integer values starting from 0. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param n4 the number of elements in the 4th dimension @param f The function computing element values @return A Factory consisting of elements `f(i1, i2, i3, i4)` for `0 <= i1 < n1`, `0 <= i2 < n2`, `0 <= i3 < n3`, and `0 <= i4 < n4`. */
  def tabulate(n1: Int, n2: Int, n3: Int, n4: Int)(f: (Int, Int, Int, Int) => A): CC[CC[CC[CC[A]]] @uncheckedVariance]

  /** Produces a five-dimensional Factory containing values of a given function over ranges of integer values starting from 0. */
  def tabulate(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int)(f: (Int, Int, Int, Int, Int) => A): CC[CC[CC[CC[CC[A]]]] @uncheckedVariance]

  /** Concatenates all argument collections into a single Factory. */
  def concat(xss: Iterable[A]*): CC[A]

  /** Fixes the element type of `factory` to `A`. */
  def toFactory(factory: IterableFactory[CC]): Factory[A, CC[A]]

  /** An empty Map. */
  def empty(): CC[K, V]

  /** A collection of type Map generated from given iterable object. */
  def from(it: IterableOnce[(K, V)]): CC[K, V]

  /** A collection of type Map that contains given key/value bindings. */
  def apply(elems: (K, V)*): CC[K, V]

  /** The default builder for Map objects. */
  def newBuilder(): Builder[(K, V), CC[K, V]]

  /** The default Factory instance for maps. */
  def mapFactory(): Factory[(K, V), CC[K, V]]

  /** Fixes the key and value types of `factory` to `K` and `V`, respectively. */
  def toFactory(factory: MapFactory[CC]): Factory[(K, V), CC[K, V]]

  /** Fixes the element type of `factory` to `A`. */
  def toFactory(factory: EvidenceIterableFactory[CC, Ev]): Factory[A, CC[A]]

  /** Implicit conversion that fixes the key and value types of `factory` to `K` and `V`, respectively. */
  def toFactory(factory: SortedMapFactory[CC]): Factory[(K, V), CC[K, V]]

}
