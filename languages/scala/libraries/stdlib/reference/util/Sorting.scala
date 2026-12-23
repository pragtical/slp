import scala.util.Sorting

/** Members of `scala.util.Sorting` from the Scala standard library. */
class Sorting {

  /** Sorts an array of `Double`s using `java.util.Arrays.sort`. */
  def quickSort(a: Array[Double]): Unit

  /** Sorts an array of `Int`s using `java.util.Arrays.sort`. */
  def quickSort(a: Array[Int]): Unit

  /** Sorts an array of `Float`s using `java.util.Arrays.sort`. */
  def quickSort(a: Array[Float]): Unit

  /** Sorts array `a` with quicksort, using the `Ordering` on its elements. This algorithm sorts in place, so no additional memory is used aside from what might be required to box individual elements during comparison. */
  def quickSort(a: Array[K]): Unit

  /** Sorts array `a` using the `Ordering` on its elements, preserving the original ordering where possible. Uses `java.util.Arrays.sort` unless `K` is a primitive type. This is the same as `stableSort(a, 0, a.length)`. */
  def stableSort(a: Array[K]): Unit

  /** Sorts array `a` or a part of it using the `Ordering` on its elements, preserving the original ordering where possible. Uses `java.util.Arrays.sort` unless `K` is a primitive type. */
  def stableSort(a: Array[K], from: Int, until: Int): Unit

  /** Sorts array `a` using function `f` that computes the less-than relation for each element. Uses `java.util.Arrays.sort` unless `K` is a primitive type. This is the same as `stableSort(a, f, 0, a.length)`. */
  def stableSort(a: Array[K], f: (K, K) => Boolean): Unit

  /** Sorts array `a` or a part of it using function `f` that computes the less-than relation for each element. Uses `java.util.Arrays.sort` unless `K` is a primitive type. */
  def stableSort(a: Array[K], f: (K, K) => Boolean, from: Int, until: Int): Unit

  /** A sorted `Array`, using the `Ordering` for the elements in the sequence `a`. Uses `java.util.Arrays.sort` unless `K` is a primitive type. */
  def stableSort(a: scala.collection.Seq[K]): Array[K]

  /** A sorted `Array`, given a function `f` that computes the less-than relation for each item in the sequence `a`. Uses `java.util.Arrays.sort` unless `K` is a primitive type. */
  def stableSort(a: scala.collection.Seq[K], f: (K, K) => Boolean): Array[K]

  /** A sorted `Array`, given an extraction function `f` that returns an ordered key for each item in the sequence `a`. Uses `java.util.Arrays.sort` unless `K` is a primitive type. */
  def stableSort(a: scala.collection.Seq[K], f: K => M): Array[K]

}
