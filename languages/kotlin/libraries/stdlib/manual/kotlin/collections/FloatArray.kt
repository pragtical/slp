package kotlin.collections

/** Use `FloatArray.all(predicate: (Float) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun FloatArray.all(predicate: (Float) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun FloatArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> FloatArray.allDistinctBy(selector: (Float) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun FloatArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> FloatArray.allEqualBy(selector: (Float) -> K): Boolean

/** Use `FloatArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun FloatArray.any(): Boolean

/** Use `FloatArray.any(predicate: (Float) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun FloatArray.any(predicate: (Float) -> Boolean): Boolean

/** Use `FloatArray.asIterable()` to obtain `Iterable<Float>`.
 * @see kotlin.collections.asIterable */
fun FloatArray.asIterable(): Iterable<Float>

/** Use `FloatArray.asList()` to obtain `List<Float>`.
 * @see kotlin.collections.asList */
fun FloatArray.asList(): List<Float>

/** Use `FloatArray.asSequence()` to obtain `Sequence<Float>`.
 * @see kotlin.collections.asSequence */
fun FloatArray.asSequence(): Sequence<Float>

/** Use `FloatArray.associate(transform: (Float) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> FloatArray.associate(transform: (Float) -> Pair<K, V>): Map<K, V>

/** Use `FloatArray.associateBy(keySelector: (Float) -> K)` to obtain `Map<K, Float>`.
 * @see kotlin.collections.associateBy */
fun <K> FloatArray.associateBy(keySelector: (Float) -> K): Map<K, Float>

/** Use `FloatArray.associateBy(keySelector: (Float) -> K, valueTransform: (Float) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> FloatArray.associateBy(keySelector: (Float) -> K, valueTransform: (Float) -> V): Map<K, V>

/** Use `FloatArray.associateByTo(destination: M, keySelector: (Float) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Float>> FloatArray.associateByTo(destination: M, keySelector: (Float) -> K): M

/** Use `FloatArray.associateByTo(destination: M, keySelector: (Float) -> K, valueTransform: (Float) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> FloatArray.associateByTo(destination: M, keySelector: (Float) -> K, valueTransform: (Float) -> V): M

/** Use `FloatArray.associateTo(destination: M, transform: (Float) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> FloatArray.associateTo(destination: M, transform: (Float) -> Pair<K, V>): M

/** Use `FloatArray.associateWith(valueSelector: (Float) -> V)` to obtain `Map<Float, V>`.
 * @see kotlin.collections.associateWith */
fun <V> FloatArray.associateWith(valueSelector: (Float) -> V): Map<Float, V>

/** Use `FloatArray.associateWithTo(destination: M, valueSelector: (Float) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Float, in V>> FloatArray.associateWithTo(destination: M, valueSelector: (Float) -> V): M

/** Use `FloatArray.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun FloatArray.average(): Double

/** Use `FloatArray.binarySearch(element: Float, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun FloatArray.binarySearch(element: Float, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `FloatArray.component1()` to obtain `Float`.
 * @see kotlin.collections.component1 */
fun FloatArray.component1(): Float

/** Use `FloatArray.component2()` to obtain `Float`.
 * @see kotlin.collections.component2 */
fun FloatArray.component2(): Float

/** Use `FloatArray.component3()` to obtain `Float`.
 * @see kotlin.collections.component3 */
fun FloatArray.component3(): Float

/** Use `FloatArray.component4()` to obtain `Float`.
 * @see kotlin.collections.component4 */
fun FloatArray.component4(): Float

/** Use `FloatArray.component5()` to obtain `Float`.
 * @see kotlin.collections.component5 */
fun FloatArray.component5(): Float

/** Use `FloatArray.contains(element: Float)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun FloatArray.contains(element: Float): Boolean

/** Use `FloatArray?.contentEquals(other: FloatArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun FloatArray?.contentEquals(other: FloatArray?): Boolean

/** Use `FloatArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun FloatArray?.contentHashCode(): Int

/** Use `FloatArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun FloatArray?.contentToString(): String

/** Use `FloatArray.copyInto(destination: FloatArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `FloatArray`.
 * @see kotlin.collections.copyInto */
fun FloatArray.copyInto(destination: FloatArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): FloatArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun FloatArray.copyOf(newSize: Int, init: (Int) -> Float): FloatArray

/** Use `FloatArray.copyOf()` to obtain `FloatArray`.
 * @see kotlin.collections.copyOf */
fun FloatArray.copyOf(): FloatArray

/** Use `FloatArray.copyOf(newSize: Int)` to obtain `FloatArray`.
 * @see kotlin.collections.copyOf */
fun FloatArray.copyOf(newSize: Int): FloatArray

/** Use `FloatArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `FloatArray`.
 * @see kotlin.collections.copyOfRange */
fun FloatArray.copyOfRange(fromIndex: Int, toIndex: Int): FloatArray

/** Use `FloatArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun FloatArray.count(): Int

/** Use `FloatArray.count(predicate: (Float) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun FloatArray.count(predicate: (Float) -> Boolean): Int

/** Use `FloatArray.distinct()` to obtain `List<Float>`.
 * @see kotlin.collections.distinct */
fun FloatArray.distinct(): List<Float>

/** Use `FloatArray.distinctBy(selector: (Float) -> K)` to obtain `List<Float>`.
 * @see kotlin.collections.distinctBy */
fun <K> FloatArray.distinctBy(selector: (Float) -> K): List<Float>

/** Use `FloatArray.drop(n: Int)` to obtain `List<Float>`.
 * @see kotlin.collections.drop */
fun FloatArray.drop(n: Int): List<Float>

/** Use `FloatArray.dropLast(n: Int)` to obtain `List<Float>`.
 * @see kotlin.collections.dropLast */
fun FloatArray.dropLast(n: Int): List<Float>

/** Use `FloatArray.dropLastWhile(predicate: (Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.dropLastWhile */
fun FloatArray.dropLastWhile(predicate: (Float) -> Boolean): List<Float>

/** Use `FloatArray.dropWhile(predicate: (Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.dropWhile */
fun FloatArray.dropWhile(predicate: (Float) -> Boolean): List<Float>

/** Use `FloatArray.elementAt(index: Int)` to obtain `Float`.
 * @see kotlin.collections.elementAt */
fun FloatArray.elementAt(index: Int): Float

/** Use `FloatArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Float)` to obtain `Float`.
 * @see kotlin.collections.elementAtOrElse */
fun FloatArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Float): Float

/** Use `FloatArray.elementAtOrNull(index: Int)` to obtain `Float?`.
 * @see kotlin.collections.elementAtOrNull */
fun FloatArray.elementAtOrNull(index: Int): Float?

/** Use `FloatArray.fill(element: Float, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun FloatArray.fill(element: Float, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `FloatArray.filter(predicate: (Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.filter */
fun FloatArray.filter(predicate: (Float) -> Boolean): List<Float>

/** Use `FloatArray.filterIndexed(predicate: (index: Int, Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.filterIndexed */
fun FloatArray.filterIndexed(predicate: (index: Int, Float) -> Boolean): List<Float>

/** Use `FloatArray.filterIndexedTo(destination: C, predicate: (index: Int, Float) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Float>> FloatArray.filterIndexedTo(destination: C, predicate: (index: Int, Float) -> Boolean): C

/** Use `FloatArray.filterNot(predicate: (Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.filterNot */
fun FloatArray.filterNot(predicate: (Float) -> Boolean): List<Float>

/** Use `FloatArray.filterNotTo(destination: C, predicate: (Float) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Float>> FloatArray.filterNotTo(destination: C, predicate: (Float) -> Boolean): C

/** Use `FloatArray.filterTo(destination: C, predicate: (Float) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Float>> FloatArray.filterTo(destination: C, predicate: (Float) -> Boolean): C

/** Use `FloatArray.find(predicate: (Float) -> Boolean)` to obtain `Float?`.
 * @see kotlin.collections.find */
fun FloatArray.find(predicate: (Float) -> Boolean): Float?

/** Use `FloatArray.findLast(predicate: (Float) -> Boolean)` to obtain `Float?`.
 * @see kotlin.collections.findLast */
fun FloatArray.findLast(predicate: (Float) -> Boolean): Float?

/** Use `FloatArray.first()` to obtain `Float`.
 * @see kotlin.collections.first */
fun FloatArray.first(): Float

/** Use `FloatArray.first(predicate: (Float) -> Boolean)` to obtain `Float`.
 * @see kotlin.collections.first */
fun FloatArray.first(predicate: (Float) -> Boolean): Float

/** Use `FloatArray.firstOrNull()` to obtain `Float?`.
 * @see kotlin.collections.firstOrNull */
fun FloatArray.firstOrNull(): Float?

/** Use `FloatArray.firstOrNull(predicate: (Float) -> Boolean)` to obtain `Float?`.
 * @see kotlin.collections.firstOrNull */
fun FloatArray.firstOrNull(predicate: (Float) -> Boolean): Float?

/** Use `FloatArray.flatMap(transform: (Float) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> FloatArray.flatMap(transform: (Float) -> Iterable<R>): List<R>

/** Use `FloatArray.flatMapIndexed(transform: (index: Int, Float) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> FloatArray.flatMapIndexed(transform: (index: Int, Float) -> Iterable<R>): List<R>

/** Use `FloatArray.flatMapIndexedTo(destination: C, transform: (index: Int, Float) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> FloatArray.flatMapIndexedTo(destination: C, transform: (index: Int, Float) -> Iterable<R>): C

/** Use `FloatArray.flatMapTo(destination: C, transform: (Float) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> FloatArray.flatMapTo(destination: C, transform: (Float) -> Iterable<R>): C

/** Use `FloatArray.fold(initial: R, operation: (acc: R, Float) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> FloatArray.fold(initial: R, operation: (acc: R, Float) -> R): R

/** Use `FloatArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Float) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> FloatArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Float) -> R): R

/** Use `FloatArray.foldRight(initial: R, operation: (Float, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> FloatArray.foldRight(initial: R, operation: (Float, acc: R) -> R): R

/** Use `FloatArray.foldRightIndexed(initial: R, operation: (index: Int, Float, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> FloatArray.foldRightIndexed(initial: R, operation: (index: Int, Float, acc: R) -> R): R

/** Use `FloatArray.forEach(action: (Float) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun FloatArray.forEach(action: (Float) -> Unit): Unit

/** Use `FloatArray.forEachIndexed(action: (index: Int, Float) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun FloatArray.forEachIndexed(action: (index: Int, Float) -> Unit): Unit

/** Use `FloatArray.getOrElse(index: Int, defaultValue: (Int) -> Float)` to obtain `Float`.
 * @see kotlin.collections.getOrElse */
fun FloatArray.getOrElse(index: Int, defaultValue: (Int) -> Float): Float

/** Use `FloatArray.getOrNull(index: Int)` to obtain `Float?`.
 * @see kotlin.collections.getOrNull */
fun FloatArray.getOrNull(index: Int): Float?

/** Use `FloatArray.groupBy(keySelector: (Float) -> K)` to obtain `Map<K, List<Float>>`.
 * @see kotlin.collections.groupBy */
fun <K> FloatArray.groupBy(keySelector: (Float) -> K): Map<K, List<Float>>

/** Use `FloatArray.groupBy(keySelector: (Float) -> K, valueTransform: (Float) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> FloatArray.groupBy(keySelector: (Float) -> K, valueTransform: (Float) -> V): Map<K, List<V>>

/** Use `FloatArray.groupByTo(destination: M, keySelector: (Float) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Float>>> FloatArray.groupByTo(destination: M, keySelector: (Float) -> K): M

/** Use `FloatArray.groupByTo(destination: M, keySelector: (Float) -> K, valueTransform: (Float) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> FloatArray.groupByTo(destination: M, keySelector: (Float) -> K, valueTransform: (Float) -> V): M

/** Use `FloatArray.indexOf(element: Float)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun FloatArray.indexOf(element: Float): Int

/** Use `FloatArray.indexOfFirst(predicate: (Float) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun FloatArray.indexOfFirst(predicate: (Float) -> Boolean): Int

/** Use `FloatArray.indexOfLast(predicate: (Float) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun FloatArray.indexOfLast(predicate: (Float) -> Boolean): Int

/** Use `FloatArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val FloatArray.indices: IntRange

/** Use `FloatArray.intersect(other: Iterable<Float>)` to obtain `Set<Float>`.
 * @see kotlin.collections.intersect */
fun FloatArray.intersect(other: Iterable<Float>): Set<Float>

/** Use `FloatArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun FloatArray.isEmpty(): Boolean

/** Use `FloatArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun FloatArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun FloatArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> FloatArray.isSortedBy(selector: (Float) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> FloatArray.isSortedByDescending(selector: (Float) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun FloatArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun FloatArray.isSortedWith(comparator: Comparator<in Float>): Boolean

/** Use `FloatArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Float) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> FloatArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Float) -> CharSequence? = null): A

/** Use `FloatArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Float) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun FloatArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Float) -> CharSequence? = null): String

/** Use `FloatArray.last()` to obtain `Float`.
 * @see kotlin.collections.last */
fun FloatArray.last(): Float

/** Use `FloatArray.last(predicate: (Float) -> Boolean)` to obtain `Float`.
 * @see kotlin.collections.last */
fun FloatArray.last(predicate: (Float) -> Boolean): Float

/** Use `FloatArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val FloatArray.lastIndex: Int

/** Use `FloatArray.lastIndexOf(element: Float)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun FloatArray.lastIndexOf(element: Float): Int

/** Use `FloatArray.lastOrNull()` to obtain `Float?`.
 * @see kotlin.collections.lastOrNull */
fun FloatArray.lastOrNull(): Float?

/** Use `FloatArray.lastOrNull(predicate: (Float) -> Boolean)` to obtain `Float?`.
 * @see kotlin.collections.lastOrNull */
fun FloatArray.lastOrNull(predicate: (Float) -> Boolean): Float?

/** Use `FloatArray.map(transform: (Float) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> FloatArray.map(transform: (Float) -> R): List<R>

/** Use `FloatArray.mapIndexed(transform: (index: Int, Float) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> FloatArray.mapIndexed(transform: (index: Int, Float) -> R): List<R>

/** Use `FloatArray.mapIndexedTo(destination: C, transform: (index: Int, Float) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> FloatArray.mapIndexedTo(destination: C, transform: (index: Int, Float) -> R): C

/** Use `FloatArray.mapTo(destination: C, transform: (Float) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> FloatArray.mapTo(destination: C, transform: (Float) -> R): C

/** Use `FloatArray.max()` to obtain `Float`.
 * @see kotlin.collections.max */
fun FloatArray.max(): Float

/** Use `FloatArray.max()` to obtain `Float?`.
 * @see kotlin.collections.max */
fun FloatArray.max(): Float?

/** Use `FloatArray.maxBy(selector: (Float) -> R)` to obtain `Float`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> FloatArray.maxBy(selector: (Float) -> R): Float

/** Use `FloatArray.maxBy(selector: (Float) -> R)` to obtain `Float?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> FloatArray.maxBy(selector: (Float) -> R): Float?

/** Use `FloatArray.maxByOrNull(selector: (Float) -> R)` to obtain `Float?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> FloatArray.maxByOrNull(selector: (Float) -> R): Float?

/** Use `FloatArray.maxOf(selector: (Float) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun FloatArray.maxOf(selector: (Float) -> Double): Double

/** Use `FloatArray.maxOf(selector: (Float) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun FloatArray.maxOf(selector: (Float) -> Float): Float

/** Use `FloatArray.maxOf(selector: (Float) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> FloatArray.maxOf(selector: (Float) -> R): R

/** Use `FloatArray.maxOfOrNull(selector: (Float) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun FloatArray.maxOfOrNull(selector: (Float) -> Double): Double?

/** Use `FloatArray.maxOfOrNull(selector: (Float) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun FloatArray.maxOfOrNull(selector: (Float) -> Float): Float?

/** Use `FloatArray.maxOfOrNull(selector: (Float) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> FloatArray.maxOfOrNull(selector: (Float) -> R): R?

/** Use `FloatArray.maxOfWith(comparator: Comparator<in R>, selector: (Float) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> FloatArray.maxOfWith(comparator: Comparator<in R>, selector: (Float) -> R): R

/** Use `FloatArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Float) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> FloatArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Float) -> R): R?

/** Use `FloatArray.maxOrNull()` to obtain `Float?`.
 * @see kotlin.collections.maxOrNull */
fun FloatArray.maxOrNull(): Float?

/** Use `FloatArray.maxWith(comparator: Comparator<in Float>)` to obtain `Float`.
 * @see kotlin.collections.maxWith */
fun FloatArray.maxWith(comparator: Comparator<in Float>): Float

/** Use `FloatArray.maxWith(comparator: Comparator<in Float>)` to obtain `Float?`.
 * @see kotlin.collections.maxWith */
fun FloatArray.maxWith(comparator: Comparator<in Float>): Float?

/** Use `FloatArray.maxWithOrNull(comparator: Comparator<in Float>)` to obtain `Float?`.
 * @see kotlin.collections.maxWithOrNull */
fun FloatArray.maxWithOrNull(comparator: Comparator<in Float>): Float?

/** Use `FloatArray.min()` to obtain `Float`.
 * @see kotlin.collections.min */
fun FloatArray.min(): Float

/** Use `FloatArray.min()` to obtain `Float?`.
 * @see kotlin.collections.min */
fun FloatArray.min(): Float?

/** Use `FloatArray.minBy(selector: (Float) -> R)` to obtain `Float`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> FloatArray.minBy(selector: (Float) -> R): Float

/** Use `FloatArray.minBy(selector: (Float) -> R)` to obtain `Float?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> FloatArray.minBy(selector: (Float) -> R): Float?

/** Use `FloatArray.minByOrNull(selector: (Float) -> R)` to obtain `Float?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> FloatArray.minByOrNull(selector: (Float) -> R): Float?

/** Use `FloatArray.minOf(selector: (Float) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun FloatArray.minOf(selector: (Float) -> Double): Double

/** Use `FloatArray.minOf(selector: (Float) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun FloatArray.minOf(selector: (Float) -> Float): Float

/** Use `FloatArray.minOf(selector: (Float) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> FloatArray.minOf(selector: (Float) -> R): R

/** Use `FloatArray.minOfOrNull(selector: (Float) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun FloatArray.minOfOrNull(selector: (Float) -> Double): Double?

/** Use `FloatArray.minOfOrNull(selector: (Float) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun FloatArray.minOfOrNull(selector: (Float) -> Float): Float?

/** Use `FloatArray.minOfOrNull(selector: (Float) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> FloatArray.minOfOrNull(selector: (Float) -> R): R?

/** Use `FloatArray.minOfWith(comparator: Comparator<in R>, selector: (Float) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> FloatArray.minOfWith(comparator: Comparator<in R>, selector: (Float) -> R): R

/** Use `FloatArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Float) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> FloatArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Float) -> R): R?

/** Use `FloatArray.minOrNull()` to obtain `Float?`.
 * @see kotlin.collections.minOrNull */
fun FloatArray.minOrNull(): Float?

/** Use `FloatArray.minWith(comparator: Comparator<in Float>)` to obtain `Float`.
 * @see kotlin.collections.minWith */
fun FloatArray.minWith(comparator: Comparator<in Float>): Float

/** Use `FloatArray.minWith(comparator: Comparator<in Float>)` to obtain `Float?`.
 * @see kotlin.collections.minWith */
fun FloatArray.minWith(comparator: Comparator<in Float>): Float?

/** Use `FloatArray.minWithOrNull(comparator: Comparator<in Float>)` to obtain `Float?`.
 * @see kotlin.collections.minWithOrNull */
fun FloatArray.minWithOrNull(comparator: Comparator<in Float>): Float?

/** Use `FloatArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun FloatArray.none(): Boolean

/** Use `FloatArray.none(predicate: (Float) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun FloatArray.none(predicate: (Float) -> Boolean): Boolean

/** Use `FloatArray.onEach(action: (Float) -> Unit)` to obtain `FloatArray`.
 * @see kotlin.collections.onEach */
fun FloatArray.onEach(action: (Float) -> Unit): FloatArray

/** Use `FloatArray.onEachIndexed(action: (index: Int, Float) -> Unit)` to obtain `FloatArray`.
 * @see kotlin.collections.onEachIndexed */
fun FloatArray.onEachIndexed(action: (index: Int, Float) -> Unit): FloatArray

/** Use `FloatArray.partition(predicate: (Float) -> Boolean)` to obtain `Pair<List<Float>, List<Float>>`.
 * @see kotlin.collections.partition */
fun FloatArray.partition(predicate: (Float) -> Boolean): Pair<List<Float>, List<Float>>

/** Use `FloatArray.plus(element: Float)` to obtain `FloatArray`.
 * @see kotlin.collections.plus */
fun FloatArray.plus(element: Float): FloatArray

/** Use `FloatArray.plus(elements: Collection<Float>)` to obtain `FloatArray`.
 * @see kotlin.collections.plus */
fun FloatArray.plus(elements: Collection<Float>): FloatArray

/** Use `FloatArray.plus(elements: FloatArray)` to obtain `FloatArray`.
 * @see kotlin.collections.plus */
fun FloatArray.plus(elements: FloatArray): FloatArray

/** Use `FloatArray.random()` to obtain `Float`.
 * @see kotlin.collections.random */
fun FloatArray.random(): Float

/** Use `FloatArray.random(random: Random)` to obtain `Float`.
 * @see kotlin.collections.random */
fun FloatArray.random(random: Random): Float

/** Use `FloatArray.randomOrNull()` to obtain `Float?`.
 * @see kotlin.collections.randomOrNull */
fun FloatArray.randomOrNull(): Float?

/** Use `FloatArray.randomOrNull(random: Random)` to obtain `Float?`.
 * @see kotlin.collections.randomOrNull */
fun FloatArray.randomOrNull(random: Random): Float?

/** Use `FloatArray.reduce(operation: (acc: Float, Float) -> Float)` to obtain `Float`.
 * @see kotlin.collections.reduce */
fun FloatArray.reduce(operation: (acc: Float, Float) -> Float): Float

/** Use `FloatArray.reduceIndexed(operation: (index: Int, acc: Float, Float) -> Float)` to obtain `Float`.
 * @see kotlin.collections.reduceIndexed */
fun FloatArray.reduceIndexed(operation: (index: Int, acc: Float, Float) -> Float): Float

/** Use `FloatArray.reduceIndexedOrNull(operation: (index: Int, acc: Float, Float) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun FloatArray.reduceIndexedOrNull(operation: (index: Int, acc: Float, Float) -> Float): Float?

/** Use `FloatArray.reduceOrNull(operation: (acc: Float, Float) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.reduceOrNull */
fun FloatArray.reduceOrNull(operation: (acc: Float, Float) -> Float): Float?

/** Use `FloatArray.reduceRight(operation: (Float, acc: Float) -> Float)` to obtain `Float`.
 * @see kotlin.collections.reduceRight */
fun FloatArray.reduceRight(operation: (Float, acc: Float) -> Float): Float

/** Use `FloatArray.reduceRightIndexed(operation: (index: Int, Float, acc: Float) -> Float)` to obtain `Float`.
 * @see kotlin.collections.reduceRightIndexed */
fun FloatArray.reduceRightIndexed(operation: (index: Int, Float, acc: Float) -> Float): Float

/** Use `FloatArray.reduceRightIndexedOrNull(operation: (index: Int, Float, acc: Float) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun FloatArray.reduceRightIndexedOrNull(operation: (index: Int, Float, acc: Float) -> Float): Float?

/** Use `FloatArray.reduceRightOrNull(operation: (Float, acc: Float) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.reduceRightOrNull */
fun FloatArray.reduceRightOrNull(operation: (Float, acc: Float) -> Float): Float?

/** Use `FloatArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun FloatArray.reverse(): Unit

/** Use `FloatArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun FloatArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `FloatArray.reversed()` to obtain `List<Float>`.
 * @see kotlin.collections.reversed */
fun FloatArray.reversed(): List<Float>

/** Use `FloatArray.reversedArray()` to obtain `FloatArray`.
 * @see kotlin.collections.reversedArray */
fun FloatArray.reversedArray(): FloatArray

/** Use `FloatArray.runningFold(initial: R, operation: (acc: R, Float) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> FloatArray.runningFold(initial: R, operation: (acc: R, Float) -> R): List<R>

/** Use `FloatArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Float) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> FloatArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Float) -> R): List<R>

/** Use `FloatArray.runningReduce(operation: (acc: Float, Float) -> Float)` to obtain `List<Float>`.
 * @see kotlin.collections.runningReduce */
fun FloatArray.runningReduce(operation: (acc: Float, Float) -> Float): List<Float>

/** Use `FloatArray.runningReduceIndexed(operation: (index: Int, acc: Float, Float) -> Float)` to obtain `List<Float>`.
 * @see kotlin.collections.runningReduceIndexed */
fun FloatArray.runningReduceIndexed(operation: (index: Int, acc: Float, Float) -> Float): List<Float>

/** Use `FloatArray.scan(initial: R, operation: (acc: R, Float) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> FloatArray.scan(initial: R, operation: (acc: R, Float) -> R): List<R>

/** Use `FloatArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Float) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> FloatArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Float) -> R): List<R>

/** Use `FloatArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun FloatArray.shuffle(): Unit

/** Use `FloatArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun FloatArray.shuffle(random: Random): Unit

/** Use `FloatArray.single()` to obtain `Float`.
 * @see kotlin.collections.single */
fun FloatArray.single(): Float

/** Use `FloatArray.single(predicate: (Float) -> Boolean)` to obtain `Float`.
 * @see kotlin.collections.single */
fun FloatArray.single(predicate: (Float) -> Boolean): Float

/** Use `FloatArray.singleOrNull()` to obtain `Float?`.
 * @see kotlin.collections.singleOrNull */
fun FloatArray.singleOrNull(): Float?

/** Use `FloatArray.singleOrNull(predicate: (Float) -> Boolean)` to obtain `Float?`.
 * @see kotlin.collections.singleOrNull */
fun FloatArray.singleOrNull(predicate: (Float) -> Boolean): Float?

/** Use `FloatArray.slice(indices: IntRange)` to obtain `List<Float>`.
 * @see kotlin.collections.slice */
fun FloatArray.slice(indices: IntRange): List<Float>

/** Use `FloatArray.slice(indices: Iterable<Int>)` to obtain `List<Float>`.
 * @see kotlin.collections.slice */
fun FloatArray.slice(indices: Iterable<Int>): List<Float>

/** Use `FloatArray.sliceArray(indices: Collection<Int>)` to obtain `FloatArray`.
 * @see kotlin.collections.sliceArray */
fun FloatArray.sliceArray(indices: Collection<Int>): FloatArray

/** Use `FloatArray.sliceArray(indices: IntRange)` to obtain `FloatArray`.
 * @see kotlin.collections.sliceArray */
fun FloatArray.sliceArray(indices: IntRange): FloatArray

/** Use `FloatArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun FloatArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `FloatArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun FloatArray.sort(): Unit

/** Use `FloatArray.sort(noinline comparison: (a: Float, b: Float) -> Int)` for its side effects.
 * @see kotlin.collections.sort */
fun FloatArray.sort(noinline comparison: (a: Float, b: Float) -> Int): Unit

/** Use `FloatArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun FloatArray.sortDescending(): Unit

/** Use `FloatArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun FloatArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `FloatArray.sorted()` to obtain `List<Float>`.
 * @see kotlin.collections.sorted */
fun FloatArray.sorted(): List<Float>

/** Use `FloatArray.sortedArray()` to obtain `FloatArray`.
 * @see kotlin.collections.sortedArray */
fun FloatArray.sortedArray(): FloatArray

/** Use `FloatArray.sortedArrayDescending()` to obtain `FloatArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun FloatArray.sortedArrayDescending(): FloatArray

/** Use `FloatArray.sortedBy(crossinline selector: (Float) -> R?)` to obtain `List<Float>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> FloatArray.sortedBy(crossinline selector: (Float) -> R?): List<Float>

/** Use `FloatArray.sortedByDescending(crossinline selector: (Float) -> R?)` to obtain `List<Float>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> FloatArray.sortedByDescending(crossinline selector: (Float) -> R?): List<Float>

/** Use `FloatArray.sortedDescending()` to obtain `List<Float>`.
 * @see kotlin.collections.sortedDescending */
fun FloatArray.sortedDescending(): List<Float>

/** Use `FloatArray.sortedWith(comparator: Comparator<in Float>)` to obtain `List<Float>`.
 * @see kotlin.collections.sortedWith */
fun FloatArray.sortedWith(comparator: Comparator<in Float>): List<Float>

/** Use `FloatArray.subtract(other: Iterable<Float>)` to obtain `Set<Float>`.
 * @see kotlin.collections.subtract */
fun FloatArray.subtract(other: Iterable<Float>): Set<Float>

/** Use `FloatArray.sum()` to obtain `Float`.
 * @see kotlin.collections.sum */
fun FloatArray.sum(): Float

/** Use `FloatArray.sumBy(selector: (Float) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun FloatArray.sumBy(selector: (Float) -> Int): Int

/** Use `FloatArray.sumByDouble(selector: (Float) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun FloatArray.sumByDouble(selector: (Float) -> Double): Double

/** Use `FloatArray.sumOf(selector: (Float) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> Double): Double

/** Use `FloatArray.sumOf(selector: (Float) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> Int): Int

/** Use `FloatArray.sumOf(selector: (Float) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> Long): Long

/** Use `FloatArray.sumOf(selector: (Float) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> UInt): UInt

/** Use `FloatArray.sumOf(selector: (Float) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> ULong): ULong

/** Use `FloatArray.sumOf(selector: (Float) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> BigDecimal): BigDecimal

/** Use `FloatArray.sumOf(selector: (Float) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun FloatArray.sumOf(selector: (Float) -> BigInteger): BigInteger

/** Use `FloatArray.take(n: Int)` to obtain `List<Float>`.
 * @see kotlin.collections.take */
fun FloatArray.take(n: Int): List<Float>

/** Use `FloatArray.takeLast(n: Int)` to obtain `List<Float>`.
 * @see kotlin.collections.takeLast */
fun FloatArray.takeLast(n: Int): List<Float>

/** Use `FloatArray.takeLastWhile(predicate: (Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.takeLastWhile */
fun FloatArray.takeLastWhile(predicate: (Float) -> Boolean): List<Float>

/** Use `FloatArray.takeWhile(predicate: (Float) -> Boolean)` to obtain `List<Float>`.
 * @see kotlin.collections.takeWhile */
fun FloatArray.takeWhile(predicate: (Float) -> Boolean): List<Float>

/** Use `FloatArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Float>> FloatArray.toCollection(destination: C): C

/** Use `FloatArray.toHashSet()` to obtain `HashSet<Float>`.
 * @see kotlin.collections.toHashSet */
fun FloatArray.toHashSet(): HashSet<Float>

/** Use `FloatArray.toList()` to obtain `List<Float>`.
 * @see kotlin.collections.toList */
fun FloatArray.toList(): List<Float>

/** Use `FloatArray.toMutableList()` to obtain `MutableList<Float>`.
 * @see kotlin.collections.toMutableList */
fun FloatArray.toMutableList(): MutableList<Float>

/** Use `FloatArray.toMutableSet()` to obtain `MutableSet<Float>`.
 * @see kotlin.collections.toMutableSet */
fun FloatArray.toMutableSet(): MutableSet<Float>

/** Use `FloatArray.toSet()` to obtain `Set<Float>`.
 * @see kotlin.collections.toSet */
fun FloatArray.toSet(): Set<Float>

/** Use `FloatArray.toSortedSet()` to obtain `SortedSet<Float>`.
 * @see kotlin.collections.toSortedSet */
fun FloatArray.toSortedSet(): SortedSet<Float>

/** Use `FloatArray.toTypedArray()` to obtain `Array<Float>`.
 * @see kotlin.collections.toTypedArray */
fun FloatArray.toTypedArray(): Array<Float>

/** Use `FloatArray.union(other: Iterable<Float>)` to obtain `Set<Float>`.
 * @see kotlin.collections.union */
fun FloatArray.union(other: Iterable<Float>): Set<Float>

/** Use `FloatArray.withIndex()` to obtain `Iterable<IndexedValue<Float>>`.
 * @see kotlin.collections.withIndex */
fun FloatArray.withIndex(): Iterable<IndexedValue<Float>>

/** Use `FloatArray.zip(other: Array<out R>)` to obtain `List<Pair<Float, R>>`.
 * @see kotlin.collections.zip */
fun <R> FloatArray.zip(other: Array<out R>): List<Pair<Float, R>>

/** Use `FloatArray.zip(other: FloatArray)` to obtain `List<Pair<Float, Float>>`.
 * @see kotlin.collections.zip */
fun FloatArray.zip(other: FloatArray): List<Pair<Float, Float>>

/** Use `FloatArray.zip(other: Array<out R>, transform: (a: Float, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> FloatArray.zip(other: Array<out R>, transform: (a: Float, b: R) -> V): List<V>

/** Use `FloatArray.zip(other: Iterable<R>)` to obtain `List<Pair<Float, R>>`.
 * @see kotlin.collections.zip */
fun <R> FloatArray.zip(other: Iterable<R>): List<Pair<Float, R>>

/** Use `FloatArray.zip(other: Iterable<R>, transform: (a: Float, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> FloatArray.zip(other: Iterable<R>, transform: (a: Float, b: R) -> V): List<V>

/** Use `FloatArray.zip(other: FloatArray, transform: (a: Float, b: Float) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> FloatArray.zip(other: FloatArray, transform: (a: Float, b: Float) -> V): List<V>
