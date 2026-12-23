package kotlin.collections

/** Use `ULongArray.all(predicate: (ULong) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun ULongArray.all(predicate: (ULong) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun ULongArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> ULongArray.allDistinctBy(selector: (ULong) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun ULongArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> ULongArray.allEqualBy(selector: (ULong) -> K): Boolean

/** Use `ULongArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun ULongArray.any(): Boolean

/** Use `ULongArray.any(predicate: (ULong) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun ULongArray.any(predicate: (ULong) -> Boolean): Boolean

/** Use `ULongArray.asList()` to obtain `List<ULong>`.
 * @see kotlin.collections.asList */
fun ULongArray.asList(): List<ULong>

/** Returns an array of type LongArray, which is a view of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asLongArray */
fun ULongArray.asLongArray(): LongArray

/** Use `ULongArray.associateWith(valueSelector: (ULong) -> V)` to obtain `Map<ULong, V>`.
 * @see kotlin.collections.associateWith */
fun <V> ULongArray.associateWith(valueSelector: (ULong) -> V): Map<ULong, V>

/** Use `ULongArray.associateWithTo(destination: M, valueSelector: (ULong) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in ULong, in V>> ULongArray.associateWithTo(destination: M, valueSelector: (ULong) -> V): M

/** Use `ULongArray.binarySearch(element: ULong, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun ULongArray.binarySearch(element: ULong, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `ULongArray.component1()` to obtain `ULong`.
 * @see kotlin.collections.component1 */
fun ULongArray.component1(): ULong

/** Use `ULongArray.component2()` to obtain `ULong`.
 * @see kotlin.collections.component2 */
fun ULongArray.component2(): ULong

/** Use `ULongArray.component3()` to obtain `ULong`.
 * @see kotlin.collections.component3 */
fun ULongArray.component3(): ULong

/** Use `ULongArray.component4()` to obtain `ULong`.
 * @see kotlin.collections.component4 */
fun ULongArray.component4(): ULong

/** Use `ULongArray.component5()` to obtain `ULong`.
 * @see kotlin.collections.component5 */
fun ULongArray.component5(): ULong

/** Use `ULongArray?.contentEquals(other: ULongArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun ULongArray?.contentEquals(other: ULongArray?): Boolean

/** Use `ULongArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun ULongArray?.contentHashCode(): Int

/** Use `ULongArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun ULongArray?.contentToString(): String

/** Use `ULongArray.copyInto(destination: ULongArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `ULongArray`.
 * @see kotlin.collections.copyInto */
fun ULongArray.copyInto(destination: ULongArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): ULongArray

/** Use `ULongArray.copyOf()` to obtain `ULongArray`.
 * @see kotlin.collections.copyOf */
fun ULongArray.copyOf(): ULongArray

/** Use `ULongArray.copyOf(newSize: Int)` to obtain `ULongArray`.
 * @see kotlin.collections.copyOf */
fun ULongArray.copyOf(newSize: Int): ULongArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun ULongArray.copyOf(newSize: Int, init: (Int) -> ULong): ULongArray

/** Use `ULongArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `ULongArray`.
 * @see kotlin.collections.copyOfRange */
fun ULongArray.copyOfRange(fromIndex: Int, toIndex: Int): ULongArray

/** Use `ULongArray.count(predicate: (ULong) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun ULongArray.count(predicate: (ULong) -> Boolean): Int

/** Use `ULongArray.drop(n: Int)` to obtain `List<ULong>`.
 * @see kotlin.collections.drop */
fun ULongArray.drop(n: Int): List<ULong>

/** Use `ULongArray.dropLast(n: Int)` to obtain `List<ULong>`.
 * @see kotlin.collections.dropLast */
fun ULongArray.dropLast(n: Int): List<ULong>

/** Use `ULongArray.dropLastWhile(predicate: (ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.dropLastWhile */
fun ULongArray.dropLastWhile(predicate: (ULong) -> Boolean): List<ULong>

/** Use `ULongArray.dropWhile(predicate: (ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.dropWhile */
fun ULongArray.dropWhile(predicate: (ULong) -> Boolean): List<ULong>

/** Use `ULongArray.elementAt(index: Int)` to obtain `ULong`.
 * @see kotlin.collections.elementAt */
fun ULongArray.elementAt(index: Int): ULong

/** Use `ULongArray.elementAtOrElse(index: Int, defaultValue: (Int) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.elementAtOrElse */
fun ULongArray.elementAtOrElse(index: Int, defaultValue: (Int) -> ULong): ULong

/** Use `ULongArray.elementAtOrNull(index: Int)` to obtain `ULong?`.
 * @see kotlin.collections.elementAtOrNull */
fun ULongArray.elementAtOrNull(index: Int): ULong?

/** Use `ULongArray.fill(element: ULong, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun ULongArray.fill(element: ULong, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `ULongArray.filter(predicate: (ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.filter */
fun ULongArray.filter(predicate: (ULong) -> Boolean): List<ULong>

/** Use `ULongArray.filterIndexed(predicate: (index: Int, ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.filterIndexed */
fun ULongArray.filterIndexed(predicate: (index: Int, ULong) -> Boolean): List<ULong>

/** Use `ULongArray.filterIndexedTo(destination: C, predicate: (index: Int, ULong) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in ULong>> ULongArray.filterIndexedTo(destination: C, predicate: (index: Int, ULong) -> Boolean): C

/** Use `ULongArray.filterNot(predicate: (ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.filterNot */
fun ULongArray.filterNot(predicate: (ULong) -> Boolean): List<ULong>

/** Use `ULongArray.filterNotTo(destination: C, predicate: (ULong) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in ULong>> ULongArray.filterNotTo(destination: C, predicate: (ULong) -> Boolean): C

/** Use `ULongArray.filterTo(destination: C, predicate: (ULong) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in ULong>> ULongArray.filterTo(destination: C, predicate: (ULong) -> Boolean): C

/** Use `ULongArray.find(predicate: (ULong) -> Boolean)` to obtain `ULong?`.
 * @see kotlin.collections.find */
fun ULongArray.find(predicate: (ULong) -> Boolean): ULong?

/** Use `ULongArray.findLast(predicate: (ULong) -> Boolean)` to obtain `ULong?`.
 * @see kotlin.collections.findLast */
fun ULongArray.findLast(predicate: (ULong) -> Boolean): ULong?

/** Use `ULongArray.first()` to obtain `ULong`.
 * @see kotlin.collections.first */
fun ULongArray.first(): ULong

/** Use `ULongArray.first(predicate: (ULong) -> Boolean)` to obtain `ULong`.
 * @see kotlin.collections.first */
fun ULongArray.first(predicate: (ULong) -> Boolean): ULong

/** Use `ULongArray.firstOrNull()` to obtain `ULong?`.
 * @see kotlin.collections.firstOrNull */
fun ULongArray.firstOrNull(): ULong?

/** Use `ULongArray.firstOrNull(predicate: (ULong) -> Boolean)` to obtain `ULong?`.
 * @see kotlin.collections.firstOrNull */
fun ULongArray.firstOrNull(predicate: (ULong) -> Boolean): ULong?

/** Use `ULongArray.flatMap(transform: (ULong) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> ULongArray.flatMap(transform: (ULong) -> Iterable<R>): List<R>

/** Use `ULongArray.flatMapIndexed(transform: (index: Int, ULong) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> ULongArray.flatMapIndexed(transform: (index: Int, ULong) -> Iterable<R>): List<R>

/** Use `ULongArray.flatMapIndexedTo(destination: C, transform: (index: Int, ULong) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> ULongArray.flatMapIndexedTo(destination: C, transform: (index: Int, ULong) -> Iterable<R>): C

/** Use `ULongArray.flatMapTo(destination: C, transform: (ULong) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> ULongArray.flatMapTo(destination: C, transform: (ULong) -> Iterable<R>): C

/** Use `ULongArray.fold(initial: R, operation: (acc: R, ULong) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> ULongArray.fold(initial: R, operation: (acc: R, ULong) -> R): R

/** Use `ULongArray.foldIndexed(initial: R, operation: (index: Int, acc: R, ULong) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> ULongArray.foldIndexed(initial: R, operation: (index: Int, acc: R, ULong) -> R): R

/** Use `ULongArray.foldRight(initial: R, operation: (ULong, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> ULongArray.foldRight(initial: R, operation: (ULong, acc: R) -> R): R

/** Use `ULongArray.foldRightIndexed(initial: R, operation: (index: Int, ULong, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> ULongArray.foldRightIndexed(initial: R, operation: (index: Int, ULong, acc: R) -> R): R

/** Use `ULongArray.forEach(action: (ULong) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun ULongArray.forEach(action: (ULong) -> Unit): Unit

/** Use `ULongArray.forEachIndexed(action: (index: Int, ULong) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun ULongArray.forEachIndexed(action: (index: Int, ULong) -> Unit): Unit

/** Use `ULongArray.getOrElse(index: Int, defaultValue: (Int) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.getOrElse */
fun ULongArray.getOrElse(index: Int, defaultValue: (Int) -> ULong): ULong

/** Use `ULongArray.getOrNull(index: Int)` to obtain `ULong?`.
 * @see kotlin.collections.getOrNull */
fun ULongArray.getOrNull(index: Int): ULong?

/** Use `ULongArray.groupBy(keySelector: (ULong) -> K)` to obtain `Map<K, List<ULong>>`.
 * @see kotlin.collections.groupBy */
fun <K> ULongArray.groupBy(keySelector: (ULong) -> K): Map<K, List<ULong>>

/** Use `ULongArray.groupBy(keySelector: (ULong) -> K, valueTransform: (ULong) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> ULongArray.groupBy(keySelector: (ULong) -> K, valueTransform: (ULong) -> V): Map<K, List<V>>

/** Use `ULongArray.groupByTo(destination: M, keySelector: (ULong) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<ULong>>> ULongArray.groupByTo(destination: M, keySelector: (ULong) -> K): M

/** Use `ULongArray.groupByTo(destination: M, keySelector: (ULong) -> K, valueTransform: (ULong) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> ULongArray.groupByTo(destination: M, keySelector: (ULong) -> K, valueTransform: (ULong) -> V): M

/** Use `ULongArray.indexOf(element: ULong)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun ULongArray.indexOf(element: ULong): Int

/** Use `ULongArray.indexOfFirst(predicate: (ULong) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun ULongArray.indexOfFirst(predicate: (ULong) -> Boolean): Int

/** Use `ULongArray.indexOfLast(predicate: (ULong) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun ULongArray.indexOfLast(predicate: (ULong) -> Boolean): Int

/** Use `ULongArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val ULongArray.indices: IntRange

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun ULongArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> ULongArray.isSortedBy(selector: (ULong) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> ULongArray.isSortedByDescending(selector: (ULong) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun ULongArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun ULongArray.isSortedWith(comparator: Comparator<in ULong>): Boolean

/** Use `ULongArray.last()` to obtain `ULong`.
 * @see kotlin.collections.last */
fun ULongArray.last(): ULong

/** Use `ULongArray.last(predicate: (ULong) -> Boolean)` to obtain `ULong`.
 * @see kotlin.collections.last */
fun ULongArray.last(predicate: (ULong) -> Boolean): ULong

/** Use `ULongArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val ULongArray.lastIndex: Int

/** Use `ULongArray.lastIndexOf(element: ULong)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun ULongArray.lastIndexOf(element: ULong): Int

/** Use `ULongArray.lastOrNull()` to obtain `ULong?`.
 * @see kotlin.collections.lastOrNull */
fun ULongArray.lastOrNull(): ULong?

/** Use `ULongArray.lastOrNull(predicate: (ULong) -> Boolean)` to obtain `ULong?`.
 * @see kotlin.collections.lastOrNull */
fun ULongArray.lastOrNull(predicate: (ULong) -> Boolean): ULong?

/** Use `ULongArray.map(transform: (ULong) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> ULongArray.map(transform: (ULong) -> R): List<R>

/** Use `ULongArray.mapIndexed(transform: (index: Int, ULong) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> ULongArray.mapIndexed(transform: (index: Int, ULong) -> R): List<R>

/** Use `ULongArray.mapIndexedTo(destination: C, transform: (index: Int, ULong) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> ULongArray.mapIndexedTo(destination: C, transform: (index: Int, ULong) -> R): C

/** Use `ULongArray.mapTo(destination: C, transform: (ULong) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> ULongArray.mapTo(destination: C, transform: (ULong) -> R): C

/** Use `ULongArray.max()` to obtain `ULong`.
 * @see kotlin.collections.max */
fun ULongArray.max(): ULong

/** Use `ULongArray.max()` to obtain `ULong?`.
 * @see kotlin.collections.max */
fun ULongArray.max(): ULong?

/** Use `ULongArray.maxBy(selector: (ULong) -> R)` to obtain `ULong`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> ULongArray.maxBy(selector: (ULong) -> R): ULong

/** Use `ULongArray.maxBy(selector: (ULong) -> R)` to obtain `ULong?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> ULongArray.maxBy(selector: (ULong) -> R): ULong?

/** Use `ULongArray.maxByOrNull(selector: (ULong) -> R)` to obtain `ULong?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> ULongArray.maxByOrNull(selector: (ULong) -> R): ULong?

/** Use `ULongArray.maxOf(selector: (ULong) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun ULongArray.maxOf(selector: (ULong) -> Double): Double

/** Use `ULongArray.maxOf(selector: (ULong) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun ULongArray.maxOf(selector: (ULong) -> Float): Float

/** Use `ULongArray.maxOf(selector: (ULong) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> ULongArray.maxOf(selector: (ULong) -> R): R

/** Use `ULongArray.maxOfOrNull(selector: (ULong) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun ULongArray.maxOfOrNull(selector: (ULong) -> Double): Double?

/** Use `ULongArray.maxOfOrNull(selector: (ULong) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun ULongArray.maxOfOrNull(selector: (ULong) -> Float): Float?

/** Use `ULongArray.maxOfOrNull(selector: (ULong) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> ULongArray.maxOfOrNull(selector: (ULong) -> R): R?

/** Use `ULongArray.maxOfWith(comparator: Comparator<in R>, selector: (ULong) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> ULongArray.maxOfWith(comparator: Comparator<in R>, selector: (ULong) -> R): R

/** Use `ULongArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (ULong) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> ULongArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (ULong) -> R): R?

/** Use `ULongArray.maxOrNull()` to obtain `ULong?`.
 * @see kotlin.collections.maxOrNull */
fun ULongArray.maxOrNull(): ULong?

/** Use `ULongArray.maxWith(comparator: Comparator<in ULong>)` to obtain `ULong`.
 * @see kotlin.collections.maxWith */
fun ULongArray.maxWith(comparator: Comparator<in ULong>): ULong

/** Use `ULongArray.maxWith(comparator: Comparator<in ULong>)` to obtain `ULong?`.
 * @see kotlin.collections.maxWith */
fun ULongArray.maxWith(comparator: Comparator<in ULong>): ULong?

/** Use `ULongArray.maxWithOrNull(comparator: Comparator<in ULong>)` to obtain `ULong?`.
 * @see kotlin.collections.maxWithOrNull */
fun ULongArray.maxWithOrNull(comparator: Comparator<in ULong>): ULong?

/** Use `ULongArray.min()` to obtain `ULong`.
 * @see kotlin.collections.min */
fun ULongArray.min(): ULong

/** Use `ULongArray.min()` to obtain `ULong?`.
 * @see kotlin.collections.min */
fun ULongArray.min(): ULong?

/** Use `ULongArray.minBy(selector: (ULong) -> R)` to obtain `ULong`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> ULongArray.minBy(selector: (ULong) -> R): ULong

/** Use `ULongArray.minBy(selector: (ULong) -> R)` to obtain `ULong?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> ULongArray.minBy(selector: (ULong) -> R): ULong?

/** Use `ULongArray.minByOrNull(selector: (ULong) -> R)` to obtain `ULong?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> ULongArray.minByOrNull(selector: (ULong) -> R): ULong?

/** Use `ULongArray.minOf(selector: (ULong) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun ULongArray.minOf(selector: (ULong) -> Double): Double

/** Use `ULongArray.minOf(selector: (ULong) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun ULongArray.minOf(selector: (ULong) -> Float): Float

/** Use `ULongArray.minOf(selector: (ULong) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> ULongArray.minOf(selector: (ULong) -> R): R

/** Use `ULongArray.minOfOrNull(selector: (ULong) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun ULongArray.minOfOrNull(selector: (ULong) -> Double): Double?

/** Use `ULongArray.minOfOrNull(selector: (ULong) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun ULongArray.minOfOrNull(selector: (ULong) -> Float): Float?

/** Use `ULongArray.minOfOrNull(selector: (ULong) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> ULongArray.minOfOrNull(selector: (ULong) -> R): R?

/** Use `ULongArray.minOfWith(comparator: Comparator<in R>, selector: (ULong) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> ULongArray.minOfWith(comparator: Comparator<in R>, selector: (ULong) -> R): R

/** Use `ULongArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (ULong) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> ULongArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (ULong) -> R): R?

/** Use `ULongArray.minOrNull()` to obtain `ULong?`.
 * @see kotlin.collections.minOrNull */
fun ULongArray.minOrNull(): ULong?

/** Use `ULongArray.minWith(comparator: Comparator<in ULong>)` to obtain `ULong`.
 * @see kotlin.collections.minWith */
fun ULongArray.minWith(comparator: Comparator<in ULong>): ULong

/** Use `ULongArray.minWith(comparator: Comparator<in ULong>)` to obtain `ULong?`.
 * @see kotlin.collections.minWith */
fun ULongArray.minWith(comparator: Comparator<in ULong>): ULong?

/** Use `ULongArray.minWithOrNull(comparator: Comparator<in ULong>)` to obtain `ULong?`.
 * @see kotlin.collections.minWithOrNull */
fun ULongArray.minWithOrNull(comparator: Comparator<in ULong>): ULong?

/** Use `ULongArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun ULongArray.none(): Boolean

/** Use `ULongArray.none(predicate: (ULong) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun ULongArray.none(predicate: (ULong) -> Boolean): Boolean

/** Use `ULongArray.onEach(action: (ULong) -> Unit)` to obtain `ULongArray`.
 * @see kotlin.collections.onEach */
fun ULongArray.onEach(action: (ULong) -> Unit): ULongArray

/** Use `ULongArray.onEachIndexed(action: (index: Int, ULong) -> Unit)` to obtain `ULongArray`.
 * @see kotlin.collections.onEachIndexed */
fun ULongArray.onEachIndexed(action: (index: Int, ULong) -> Unit): ULongArray

/** Use `ULongArray.plus(element: ULong)` to obtain `ULongArray`.
 * @see kotlin.collections.plus */
fun ULongArray.plus(element: ULong): ULongArray

/** Use `ULongArray.plus(elements: Collection<ULong>)` to obtain `ULongArray`.
 * @see kotlin.collections.plus */
fun ULongArray.plus(elements: Collection<ULong>): ULongArray

/** Use `ULongArray.plus(elements: ULongArray)` to obtain `ULongArray`.
 * @see kotlin.collections.plus */
fun ULongArray.plus(elements: ULongArray): ULongArray

/** Use `ULongArray.random()` to obtain `ULong`.
 * @see kotlin.collections.random */
fun ULongArray.random(): ULong

/** Use `ULongArray.random(random: Random)` to obtain `ULong`.
 * @see kotlin.collections.random */
fun ULongArray.random(random: Random): ULong

/** Use `ULongArray.randomOrNull()` to obtain `ULong?`.
 * @see kotlin.collections.randomOrNull */
fun ULongArray.randomOrNull(): ULong?

/** Use `ULongArray.randomOrNull(random: Random)` to obtain `ULong?`.
 * @see kotlin.collections.randomOrNull */
fun ULongArray.randomOrNull(random: Random): ULong?

/** Use `ULongArray.reduce(operation: (acc: ULong, ULong) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.reduce */
fun ULongArray.reduce(operation: (acc: ULong, ULong) -> ULong): ULong

/** Use `ULongArray.reduceIndexed(operation: (index: Int, acc: ULong, ULong) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.reduceIndexed */
fun ULongArray.reduceIndexed(operation: (index: Int, acc: ULong, ULong) -> ULong): ULong

/** Use `ULongArray.reduceIndexedOrNull(operation: (index: Int, acc: ULong, ULong) -> ULong)` to obtain `ULong?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun ULongArray.reduceIndexedOrNull(operation: (index: Int, acc: ULong, ULong) -> ULong): ULong?

/** Use `ULongArray.reduceOrNull(operation: (acc: ULong, ULong) -> ULong)` to obtain `ULong?`.
 * @see kotlin.collections.reduceOrNull */
fun ULongArray.reduceOrNull(operation: (acc: ULong, ULong) -> ULong): ULong?

/** Use `ULongArray.reduceRight(operation: (ULong, acc: ULong) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.reduceRight */
fun ULongArray.reduceRight(operation: (ULong, acc: ULong) -> ULong): ULong

/** Use `ULongArray.reduceRightIndexed(operation: (index: Int, ULong, acc: ULong) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.reduceRightIndexed */
fun ULongArray.reduceRightIndexed(operation: (index: Int, ULong, acc: ULong) -> ULong): ULong

/** Use `ULongArray.reduceRightIndexedOrNull(operation: (index: Int, ULong, acc: ULong) -> ULong)` to obtain `ULong?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun ULongArray.reduceRightIndexedOrNull(operation: (index: Int, ULong, acc: ULong) -> ULong): ULong?

/** Use `ULongArray.reduceRightOrNull(operation: (ULong, acc: ULong) -> ULong)` to obtain `ULong?`.
 * @see kotlin.collections.reduceRightOrNull */
fun ULongArray.reduceRightOrNull(operation: (ULong, acc: ULong) -> ULong): ULong?

/** Use `ULongArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun ULongArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `ULongArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun ULongArray.reverse(): Unit

/** Use `ULongArray.reversed()` to obtain `List<ULong>`.
 * @see kotlin.collections.reversed */
fun ULongArray.reversed(): List<ULong>

/** Use `ULongArray.reversedArray()` to obtain `ULongArray`.
 * @see kotlin.collections.reversedArray */
fun ULongArray.reversedArray(): ULongArray

/** Use `ULongArray.runningFold(initial: R, operation: (acc: R, ULong) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> ULongArray.runningFold(initial: R, operation: (acc: R, ULong) -> R): List<R>

/** Use `ULongArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, ULong) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> ULongArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, ULong) -> R): List<R>

/** Use `ULongArray.runningReduce(operation: (acc: ULong, ULong) -> ULong)` to obtain `List<ULong>`.
 * @see kotlin.collections.runningReduce */
fun ULongArray.runningReduce(operation: (acc: ULong, ULong) -> ULong): List<ULong>

/** Use `ULongArray.runningReduceIndexed(operation: (index: Int, acc: ULong, ULong) -> ULong)` to obtain `List<ULong>`.
 * @see kotlin.collections.runningReduceIndexed */
fun ULongArray.runningReduceIndexed(operation: (index: Int, acc: ULong, ULong) -> ULong): List<ULong>

/** Use `ULongArray.scan(initial: R, operation: (acc: R, ULong) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> ULongArray.scan(initial: R, operation: (acc: R, ULong) -> R): List<R>

/** Use `ULongArray.scanIndexed(initial: R, operation: (index: Int, acc: R, ULong) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> ULongArray.scanIndexed(initial: R, operation: (index: Int, acc: R, ULong) -> R): List<R>

/** Use `ULongArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun ULongArray.shuffle(): Unit

/** Use `ULongArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun ULongArray.shuffle(random: Random): Unit

/** Use `ULongArray.single()` to obtain `ULong`.
 * @see kotlin.collections.single */
fun ULongArray.single(): ULong

/** Use `ULongArray.single(predicate: (ULong) -> Boolean)` to obtain `ULong`.
 * @see kotlin.collections.single */
fun ULongArray.single(predicate: (ULong) -> Boolean): ULong

/** Use `ULongArray.singleOrNull()` to obtain `ULong?`.
 * @see kotlin.collections.singleOrNull */
fun ULongArray.singleOrNull(): ULong?

/** Use `ULongArray.singleOrNull(predicate: (ULong) -> Boolean)` to obtain `ULong?`.
 * @see kotlin.collections.singleOrNull */
fun ULongArray.singleOrNull(predicate: (ULong) -> Boolean): ULong?

/** Use `ULongArray.slice(indices: IntRange)` to obtain `List<ULong>`.
 * @see kotlin.collections.slice */
fun ULongArray.slice(indices: IntRange): List<ULong>

/** Use `ULongArray.slice(indices: Iterable<Int>)` to obtain `List<ULong>`.
 * @see kotlin.collections.slice */
fun ULongArray.slice(indices: Iterable<Int>): List<ULong>

/** Use `ULongArray.sliceArray(indices: Collection<Int>)` to obtain `ULongArray`.
 * @see kotlin.collections.sliceArray */
fun ULongArray.sliceArray(indices: Collection<Int>): ULongArray

/** Use `ULongArray.sliceArray(indices: IntRange)` to obtain `ULongArray`.
 * @see kotlin.collections.sliceArray */
fun ULongArray.sliceArray(indices: IntRange): ULongArray

/** Use `ULongArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun ULongArray.sort(): Unit

/** Use `ULongArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun ULongArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `ULongArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun ULongArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `ULongArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun ULongArray.sortDescending(): Unit

/** Use `ULongArray.sorted()` to obtain `List<ULong>`.
 * @see kotlin.collections.sorted */
fun ULongArray.sorted(): List<ULong>

/** Use `ULongArray.sortedArray()` to obtain `ULongArray`.
 * @see kotlin.collections.sortedArray */
fun ULongArray.sortedArray(): ULongArray

/** Use `ULongArray.sortedArrayDescending()` to obtain `ULongArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun ULongArray.sortedArrayDescending(): ULongArray

/** Use `ULongArray.sortedDescending()` to obtain `List<ULong>`.
 * @see kotlin.collections.sortedDescending */
fun ULongArray.sortedDescending(): List<ULong>

/** Use `ULongArray.sum()` to obtain `ULong`.
 * @see kotlin.collections.sum */
fun ULongArray.sum(): ULong

/** Use `ULongArray.sumBy(selector: (ULong) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumBy */
fun ULongArray.sumBy(selector: (ULong) -> UInt): UInt

/** Use `ULongArray.sumByDouble(selector: (ULong) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun ULongArray.sumByDouble(selector: (ULong) -> Double): Double

/** Use `ULongArray.sumOf(selector: (ULong) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> Double): Double

/** Use `ULongArray.sumOf(selector: (ULong) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> Int): Int

/** Use `ULongArray.sumOf(selector: (ULong) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> Long): Long

/** Use `ULongArray.sumOf(selector: (ULong) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> UInt): UInt

/** Use `ULongArray.sumOf(selector: (ULong) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> ULong): ULong

/** Use `ULongArray.sumOf(selector: (ULong) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> BigDecimal): BigDecimal

/** Use `ULongArray.sumOf(selector: (ULong) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun ULongArray.sumOf(selector: (ULong) -> BigInteger): BigInteger

/** Use `ULongArray.take(n: Int)` to obtain `List<ULong>`.
 * @see kotlin.collections.take */
fun ULongArray.take(n: Int): List<ULong>

/** Use `ULongArray.takeLast(n: Int)` to obtain `List<ULong>`.
 * @see kotlin.collections.takeLast */
fun ULongArray.takeLast(n: Int): List<ULong>

/** Use `ULongArray.takeLastWhile(predicate: (ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.takeLastWhile */
fun ULongArray.takeLastWhile(predicate: (ULong) -> Boolean): List<ULong>

/** Use `ULongArray.takeWhile(predicate: (ULong) -> Boolean)` to obtain `List<ULong>`.
 * @see kotlin.collections.takeWhile */
fun ULongArray.takeWhile(predicate: (ULong) -> Boolean): List<ULong>

/** Returns an array of type LongArray, which is a copy of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toLongArray */
fun ULongArray.toLongArray(): LongArray

/** Use `ULongArray.toTypedArray()` to obtain `Array<ULong>`.
 * @see kotlin.collections.toTypedArray */
fun ULongArray.toTypedArray(): Array<ULong>

/** Use `ULongArray.withIndex()` to obtain `Iterable<IndexedValue<ULong>>`.
 * @see kotlin.collections.withIndex */
fun ULongArray.withIndex(): Iterable<IndexedValue<ULong>>

/** Use `ULongArray.zip(other: Array<out R>)` to obtain `List<Pair<ULong, R>>`.
 * @see kotlin.collections.zip */
fun <R> ULongArray.zip(other: Array<out R>): List<Pair<ULong, R>>

/** Use `ULongArray.zip(other: ULongArray)` to obtain `List<Pair<ULong, ULong>>`.
 * @see kotlin.collections.zip */
fun ULongArray.zip(other: ULongArray): List<Pair<ULong, ULong>>

/** Use `ULongArray.zip(other: Array<out R>, transform: (a: ULong, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> ULongArray.zip(other: Array<out R>, transform: (a: ULong, b: R) -> V): List<V>

/** Use `ULongArray.zip(other: Iterable<R>)` to obtain `List<Pair<ULong, R>>`.
 * @see kotlin.collections.zip */
fun <R> ULongArray.zip(other: Iterable<R>): List<Pair<ULong, R>>

/** Use `ULongArray.zip(other: Iterable<R>, transform: (a: ULong, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> ULongArray.zip(other: Iterable<R>, transform: (a: ULong, b: R) -> V): List<V>

/** Use `ULongArray.zip(other: ULongArray, transform: (a: ULong, b: ULong) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> ULongArray.zip(other: ULongArray, transform: (a: ULong, b: ULong) -> V): List<V>
