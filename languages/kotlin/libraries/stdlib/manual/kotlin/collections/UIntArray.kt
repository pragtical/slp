package kotlin.collections

/** Use `UIntArray.all(predicate: (UInt) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun UIntArray.all(predicate: (UInt) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun UIntArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> UIntArray.allDistinctBy(selector: (UInt) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun UIntArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> UIntArray.allEqualBy(selector: (UInt) -> K): Boolean

/** Use `UIntArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun UIntArray.any(): Boolean

/** Use `UIntArray.any(predicate: (UInt) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun UIntArray.any(predicate: (UInt) -> Boolean): Boolean

/** Returns an array of type IntArray, which is a view of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asIntArray */
fun UIntArray.asIntArray(): IntArray

/** Use `UIntArray.asList()` to obtain `List<UInt>`.
 * @see kotlin.collections.asList */
fun UIntArray.asList(): List<UInt>

/** Use `UIntArray.associateWith(valueSelector: (UInt) -> V)` to obtain `Map<UInt, V>`.
 * @see kotlin.collections.associateWith */
fun <V> UIntArray.associateWith(valueSelector: (UInt) -> V): Map<UInt, V>

/** Use `UIntArray.associateWithTo(destination: M, valueSelector: (UInt) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in UInt, in V>> UIntArray.associateWithTo(destination: M, valueSelector: (UInt) -> V): M

/** Use `UIntArray.binarySearch(element: UInt, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun UIntArray.binarySearch(element: UInt, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `UIntArray.component1()` to obtain `UInt`.
 * @see kotlin.collections.component1 */
fun UIntArray.component1(): UInt

/** Use `UIntArray.component2()` to obtain `UInt`.
 * @see kotlin.collections.component2 */
fun UIntArray.component2(): UInt

/** Use `UIntArray.component3()` to obtain `UInt`.
 * @see kotlin.collections.component3 */
fun UIntArray.component3(): UInt

/** Use `UIntArray.component4()` to obtain `UInt`.
 * @see kotlin.collections.component4 */
fun UIntArray.component4(): UInt

/** Use `UIntArray.component5()` to obtain `UInt`.
 * @see kotlin.collections.component5 */
fun UIntArray.component5(): UInt

/** Use `UIntArray?.contentEquals(other: UIntArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun UIntArray?.contentEquals(other: UIntArray?): Boolean

/** Use `UIntArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun UIntArray?.contentHashCode(): Int

/** Use `UIntArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun UIntArray?.contentToString(): String

/** Use `UIntArray.copyInto(destination: UIntArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `UIntArray`.
 * @see kotlin.collections.copyInto */
fun UIntArray.copyInto(destination: UIntArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): UIntArray

/** Use `UIntArray.copyOf()` to obtain `UIntArray`.
 * @see kotlin.collections.copyOf */
fun UIntArray.copyOf(): UIntArray

/** Use `UIntArray.copyOf(newSize: Int)` to obtain `UIntArray`.
 * @see kotlin.collections.copyOf */
fun UIntArray.copyOf(newSize: Int): UIntArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun UIntArray.copyOf(newSize: Int, init: (Int) -> UInt): UIntArray

/** Use `UIntArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `UIntArray`.
 * @see kotlin.collections.copyOfRange */
fun UIntArray.copyOfRange(fromIndex: Int, toIndex: Int): UIntArray

/** Use `UIntArray.count(predicate: (UInt) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun UIntArray.count(predicate: (UInt) -> Boolean): Int

/** Use `UIntArray.drop(n: Int)` to obtain `List<UInt>`.
 * @see kotlin.collections.drop */
fun UIntArray.drop(n: Int): List<UInt>

/** Use `UIntArray.dropLast(n: Int)` to obtain `List<UInt>`.
 * @see kotlin.collections.dropLast */
fun UIntArray.dropLast(n: Int): List<UInt>

/** Use `UIntArray.dropLastWhile(predicate: (UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.dropLastWhile */
fun UIntArray.dropLastWhile(predicate: (UInt) -> Boolean): List<UInt>

/** Use `UIntArray.dropWhile(predicate: (UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.dropWhile */
fun UIntArray.dropWhile(predicate: (UInt) -> Boolean): List<UInt>

/** Use `UIntArray.elementAt(index: Int)` to obtain `UInt`.
 * @see kotlin.collections.elementAt */
fun UIntArray.elementAt(index: Int): UInt

/** Use `UIntArray.elementAtOrElse(index: Int, defaultValue: (Int) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.elementAtOrElse */
fun UIntArray.elementAtOrElse(index: Int, defaultValue: (Int) -> UInt): UInt

/** Use `UIntArray.elementAtOrNull(index: Int)` to obtain `UInt?`.
 * @see kotlin.collections.elementAtOrNull */
fun UIntArray.elementAtOrNull(index: Int): UInt?

/** Use `UIntArray.fill(element: UInt, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun UIntArray.fill(element: UInt, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `UIntArray.filter(predicate: (UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.filter */
fun UIntArray.filter(predicate: (UInt) -> Boolean): List<UInt>

/** Use `UIntArray.filterIndexed(predicate: (index: Int, UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.filterIndexed */
fun UIntArray.filterIndexed(predicate: (index: Int, UInt) -> Boolean): List<UInt>

/** Use `UIntArray.filterIndexedTo(destination: C, predicate: (index: Int, UInt) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in UInt>> UIntArray.filterIndexedTo(destination: C, predicate: (index: Int, UInt) -> Boolean): C

/** Use `UIntArray.filterNot(predicate: (UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.filterNot */
fun UIntArray.filterNot(predicate: (UInt) -> Boolean): List<UInt>

/** Use `UIntArray.filterNotTo(destination: C, predicate: (UInt) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in UInt>> UIntArray.filterNotTo(destination: C, predicate: (UInt) -> Boolean): C

/** Use `UIntArray.filterTo(destination: C, predicate: (UInt) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in UInt>> UIntArray.filterTo(destination: C, predicate: (UInt) -> Boolean): C

/** Use `UIntArray.find(predicate: (UInt) -> Boolean)` to obtain `UInt?`.
 * @see kotlin.collections.find */
fun UIntArray.find(predicate: (UInt) -> Boolean): UInt?

/** Use `UIntArray.findLast(predicate: (UInt) -> Boolean)` to obtain `UInt?`.
 * @see kotlin.collections.findLast */
fun UIntArray.findLast(predicate: (UInt) -> Boolean): UInt?

/** Use `UIntArray.first()` to obtain `UInt`.
 * @see kotlin.collections.first */
fun UIntArray.first(): UInt

/** Use `UIntArray.first(predicate: (UInt) -> Boolean)` to obtain `UInt`.
 * @see kotlin.collections.first */
fun UIntArray.first(predicate: (UInt) -> Boolean): UInt

/** Use `UIntArray.firstOrNull()` to obtain `UInt?`.
 * @see kotlin.collections.firstOrNull */
fun UIntArray.firstOrNull(): UInt?

/** Use `UIntArray.firstOrNull(predicate: (UInt) -> Boolean)` to obtain `UInt?`.
 * @see kotlin.collections.firstOrNull */
fun UIntArray.firstOrNull(predicate: (UInt) -> Boolean): UInt?

/** Use `UIntArray.flatMap(transform: (UInt) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> UIntArray.flatMap(transform: (UInt) -> Iterable<R>): List<R>

/** Use `UIntArray.flatMapIndexed(transform: (index: Int, UInt) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> UIntArray.flatMapIndexed(transform: (index: Int, UInt) -> Iterable<R>): List<R>

/** Use `UIntArray.flatMapIndexedTo(destination: C, transform: (index: Int, UInt) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> UIntArray.flatMapIndexedTo(destination: C, transform: (index: Int, UInt) -> Iterable<R>): C

/** Use `UIntArray.flatMapTo(destination: C, transform: (UInt) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> UIntArray.flatMapTo(destination: C, transform: (UInt) -> Iterable<R>): C

/** Use `UIntArray.fold(initial: R, operation: (acc: R, UInt) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> UIntArray.fold(initial: R, operation: (acc: R, UInt) -> R): R

/** Use `UIntArray.foldIndexed(initial: R, operation: (index: Int, acc: R, UInt) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> UIntArray.foldIndexed(initial: R, operation: (index: Int, acc: R, UInt) -> R): R

/** Use `UIntArray.foldRight(initial: R, operation: (UInt, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> UIntArray.foldRight(initial: R, operation: (UInt, acc: R) -> R): R

/** Use `UIntArray.foldRightIndexed(initial: R, operation: (index: Int, UInt, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> UIntArray.foldRightIndexed(initial: R, operation: (index: Int, UInt, acc: R) -> R): R

/** Use `UIntArray.forEach(action: (UInt) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun UIntArray.forEach(action: (UInt) -> Unit): Unit

/** Use `UIntArray.forEachIndexed(action: (index: Int, UInt) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun UIntArray.forEachIndexed(action: (index: Int, UInt) -> Unit): Unit

/** Use `UIntArray.getOrElse(index: Int, defaultValue: (Int) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.getOrElse */
fun UIntArray.getOrElse(index: Int, defaultValue: (Int) -> UInt): UInt

/** Use `UIntArray.getOrNull(index: Int)` to obtain `UInt?`.
 * @see kotlin.collections.getOrNull */
fun UIntArray.getOrNull(index: Int): UInt?

/** Use `UIntArray.groupBy(keySelector: (UInt) -> K)` to obtain `Map<K, List<UInt>>`.
 * @see kotlin.collections.groupBy */
fun <K> UIntArray.groupBy(keySelector: (UInt) -> K): Map<K, List<UInt>>

/** Use `UIntArray.groupBy(keySelector: (UInt) -> K, valueTransform: (UInt) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> UIntArray.groupBy(keySelector: (UInt) -> K, valueTransform: (UInt) -> V): Map<K, List<V>>

/** Use `UIntArray.groupByTo(destination: M, keySelector: (UInt) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<UInt>>> UIntArray.groupByTo(destination: M, keySelector: (UInt) -> K): M

/** Use `UIntArray.groupByTo(destination: M, keySelector: (UInt) -> K, valueTransform: (UInt) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> UIntArray.groupByTo(destination: M, keySelector: (UInt) -> K, valueTransform: (UInt) -> V): M

/** Use `UIntArray.indexOf(element: UInt)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun UIntArray.indexOf(element: UInt): Int

/** Use `UIntArray.indexOfFirst(predicate: (UInt) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun UIntArray.indexOfFirst(predicate: (UInt) -> Boolean): Int

/** Use `UIntArray.indexOfLast(predicate: (UInt) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun UIntArray.indexOfLast(predicate: (UInt) -> Boolean): Int

/** Use `UIntArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val UIntArray.indices: IntRange

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun UIntArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> UIntArray.isSortedBy(selector: (UInt) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> UIntArray.isSortedByDescending(selector: (UInt) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun UIntArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun UIntArray.isSortedWith(comparator: Comparator<in UInt>): Boolean

/** Use `UIntArray.last()` to obtain `UInt`.
 * @see kotlin.collections.last */
fun UIntArray.last(): UInt

/** Use `UIntArray.last(predicate: (UInt) -> Boolean)` to obtain `UInt`.
 * @see kotlin.collections.last */
fun UIntArray.last(predicate: (UInt) -> Boolean): UInt

/** Use `UIntArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val UIntArray.lastIndex: Int

/** Use `UIntArray.lastIndexOf(element: UInt)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun UIntArray.lastIndexOf(element: UInt): Int

/** Use `UIntArray.lastOrNull()` to obtain `UInt?`.
 * @see kotlin.collections.lastOrNull */
fun UIntArray.lastOrNull(): UInt?

/** Use `UIntArray.lastOrNull(predicate: (UInt) -> Boolean)` to obtain `UInt?`.
 * @see kotlin.collections.lastOrNull */
fun UIntArray.lastOrNull(predicate: (UInt) -> Boolean): UInt?

/** Use `UIntArray.map(transform: (UInt) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> UIntArray.map(transform: (UInt) -> R): List<R>

/** Use `UIntArray.mapIndexed(transform: (index: Int, UInt) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> UIntArray.mapIndexed(transform: (index: Int, UInt) -> R): List<R>

/** Use `UIntArray.mapIndexedTo(destination: C, transform: (index: Int, UInt) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> UIntArray.mapIndexedTo(destination: C, transform: (index: Int, UInt) -> R): C

/** Use `UIntArray.mapTo(destination: C, transform: (UInt) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> UIntArray.mapTo(destination: C, transform: (UInt) -> R): C

/** Use `UIntArray.max()` to obtain `UInt`.
 * @see kotlin.collections.max */
fun UIntArray.max(): UInt

/** Use `UIntArray.max()` to obtain `UInt?`.
 * @see kotlin.collections.max */
fun UIntArray.max(): UInt?

/** Use `UIntArray.maxBy(selector: (UInt) -> R)` to obtain `UInt`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> UIntArray.maxBy(selector: (UInt) -> R): UInt

/** Use `UIntArray.maxBy(selector: (UInt) -> R)` to obtain `UInt?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> UIntArray.maxBy(selector: (UInt) -> R): UInt?

/** Use `UIntArray.maxByOrNull(selector: (UInt) -> R)` to obtain `UInt?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> UIntArray.maxByOrNull(selector: (UInt) -> R): UInt?

/** Use `UIntArray.maxOf(selector: (UInt) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun UIntArray.maxOf(selector: (UInt) -> Double): Double

/** Use `UIntArray.maxOf(selector: (UInt) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun UIntArray.maxOf(selector: (UInt) -> Float): Float

/** Use `UIntArray.maxOf(selector: (UInt) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> UIntArray.maxOf(selector: (UInt) -> R): R

/** Use `UIntArray.maxOfOrNull(selector: (UInt) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun UIntArray.maxOfOrNull(selector: (UInt) -> Double): Double?

/** Use `UIntArray.maxOfOrNull(selector: (UInt) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun UIntArray.maxOfOrNull(selector: (UInt) -> Float): Float?

/** Use `UIntArray.maxOfOrNull(selector: (UInt) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> UIntArray.maxOfOrNull(selector: (UInt) -> R): R?

/** Use `UIntArray.maxOfWith(comparator: Comparator<in R>, selector: (UInt) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> UIntArray.maxOfWith(comparator: Comparator<in R>, selector: (UInt) -> R): R

/** Use `UIntArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (UInt) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> UIntArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (UInt) -> R): R?

/** Use `UIntArray.maxOrNull()` to obtain `UInt?`.
 * @see kotlin.collections.maxOrNull */
fun UIntArray.maxOrNull(): UInt?

/** Use `UIntArray.maxWith(comparator: Comparator<in UInt>)` to obtain `UInt`.
 * @see kotlin.collections.maxWith */
fun UIntArray.maxWith(comparator: Comparator<in UInt>): UInt

/** Use `UIntArray.maxWith(comparator: Comparator<in UInt>)` to obtain `UInt?`.
 * @see kotlin.collections.maxWith */
fun UIntArray.maxWith(comparator: Comparator<in UInt>): UInt?

/** Use `UIntArray.maxWithOrNull(comparator: Comparator<in UInt>)` to obtain `UInt?`.
 * @see kotlin.collections.maxWithOrNull */
fun UIntArray.maxWithOrNull(comparator: Comparator<in UInt>): UInt?

/** Use `UIntArray.min()` to obtain `UInt`.
 * @see kotlin.collections.min */
fun UIntArray.min(): UInt

/** Use `UIntArray.min()` to obtain `UInt?`.
 * @see kotlin.collections.min */
fun UIntArray.min(): UInt?

/** Use `UIntArray.minBy(selector: (UInt) -> R)` to obtain `UInt`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> UIntArray.minBy(selector: (UInt) -> R): UInt

/** Use `UIntArray.minBy(selector: (UInt) -> R)` to obtain `UInt?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> UIntArray.minBy(selector: (UInt) -> R): UInt?

/** Use `UIntArray.minByOrNull(selector: (UInt) -> R)` to obtain `UInt?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> UIntArray.minByOrNull(selector: (UInt) -> R): UInt?

/** Use `UIntArray.minOf(selector: (UInt) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun UIntArray.minOf(selector: (UInt) -> Double): Double

/** Use `UIntArray.minOf(selector: (UInt) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun UIntArray.minOf(selector: (UInt) -> Float): Float

/** Use `UIntArray.minOf(selector: (UInt) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> UIntArray.minOf(selector: (UInt) -> R): R

/** Use `UIntArray.minOfOrNull(selector: (UInt) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun UIntArray.minOfOrNull(selector: (UInt) -> Double): Double?

/** Use `UIntArray.minOfOrNull(selector: (UInt) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun UIntArray.minOfOrNull(selector: (UInt) -> Float): Float?

/** Use `UIntArray.minOfOrNull(selector: (UInt) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> UIntArray.minOfOrNull(selector: (UInt) -> R): R?

/** Use `UIntArray.minOfWith(comparator: Comparator<in R>, selector: (UInt) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> UIntArray.minOfWith(comparator: Comparator<in R>, selector: (UInt) -> R): R

/** Use `UIntArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (UInt) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> UIntArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (UInt) -> R): R?

/** Use `UIntArray.minOrNull()` to obtain `UInt?`.
 * @see kotlin.collections.minOrNull */
fun UIntArray.minOrNull(): UInt?

/** Use `UIntArray.minWith(comparator: Comparator<in UInt>)` to obtain `UInt`.
 * @see kotlin.collections.minWith */
fun UIntArray.minWith(comparator: Comparator<in UInt>): UInt

/** Use `UIntArray.minWith(comparator: Comparator<in UInt>)` to obtain `UInt?`.
 * @see kotlin.collections.minWith */
fun UIntArray.minWith(comparator: Comparator<in UInt>): UInt?

/** Use `UIntArray.minWithOrNull(comparator: Comparator<in UInt>)` to obtain `UInt?`.
 * @see kotlin.collections.minWithOrNull */
fun UIntArray.minWithOrNull(comparator: Comparator<in UInt>): UInt?

/** Use `UIntArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun UIntArray.none(): Boolean

/** Use `UIntArray.none(predicate: (UInt) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun UIntArray.none(predicate: (UInt) -> Boolean): Boolean

/** Use `UIntArray.onEach(action: (UInt) -> Unit)` to obtain `UIntArray`.
 * @see kotlin.collections.onEach */
fun UIntArray.onEach(action: (UInt) -> Unit): UIntArray

/** Use `UIntArray.onEachIndexed(action: (index: Int, UInt) -> Unit)` to obtain `UIntArray`.
 * @see kotlin.collections.onEachIndexed */
fun UIntArray.onEachIndexed(action: (index: Int, UInt) -> Unit): UIntArray

/** Use `UIntArray.plus(element: UInt)` to obtain `UIntArray`.
 * @see kotlin.collections.plus */
fun UIntArray.plus(element: UInt): UIntArray

/** Use `UIntArray.plus(elements: Collection<UInt>)` to obtain `UIntArray`.
 * @see kotlin.collections.plus */
fun UIntArray.plus(elements: Collection<UInt>): UIntArray

/** Use `UIntArray.plus(elements: UIntArray)` to obtain `UIntArray`.
 * @see kotlin.collections.plus */
fun UIntArray.plus(elements: UIntArray): UIntArray

/** Use `UIntArray.random()` to obtain `UInt`.
 * @see kotlin.collections.random */
fun UIntArray.random(): UInt

/** Use `UIntArray.random(random: Random)` to obtain `UInt`.
 * @see kotlin.collections.random */
fun UIntArray.random(random: Random): UInt

/** Use `UIntArray.randomOrNull()` to obtain `UInt?`.
 * @see kotlin.collections.randomOrNull */
fun UIntArray.randomOrNull(): UInt?

/** Use `UIntArray.randomOrNull(random: Random)` to obtain `UInt?`.
 * @see kotlin.collections.randomOrNull */
fun UIntArray.randomOrNull(random: Random): UInt?

/** Use `UIntArray.reduce(operation: (acc: UInt, UInt) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.reduce */
fun UIntArray.reduce(operation: (acc: UInt, UInt) -> UInt): UInt

/** Use `UIntArray.reduceIndexed(operation: (index: Int, acc: UInt, UInt) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.reduceIndexed */
fun UIntArray.reduceIndexed(operation: (index: Int, acc: UInt, UInt) -> UInt): UInt

/** Use `UIntArray.reduceIndexedOrNull(operation: (index: Int, acc: UInt, UInt) -> UInt)` to obtain `UInt?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun UIntArray.reduceIndexedOrNull(operation: (index: Int, acc: UInt, UInt) -> UInt): UInt?

/** Use `UIntArray.reduceOrNull(operation: (acc: UInt, UInt) -> UInt)` to obtain `UInt?`.
 * @see kotlin.collections.reduceOrNull */
fun UIntArray.reduceOrNull(operation: (acc: UInt, UInt) -> UInt): UInt?

/** Use `UIntArray.reduceRight(operation: (UInt, acc: UInt) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.reduceRight */
fun UIntArray.reduceRight(operation: (UInt, acc: UInt) -> UInt): UInt

/** Use `UIntArray.reduceRightIndexed(operation: (index: Int, UInt, acc: UInt) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.reduceRightIndexed */
fun UIntArray.reduceRightIndexed(operation: (index: Int, UInt, acc: UInt) -> UInt): UInt

/** Use `UIntArray.reduceRightIndexedOrNull(operation: (index: Int, UInt, acc: UInt) -> UInt)` to obtain `UInt?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun UIntArray.reduceRightIndexedOrNull(operation: (index: Int, UInt, acc: UInt) -> UInt): UInt?

/** Use `UIntArray.reduceRightOrNull(operation: (UInt, acc: UInt) -> UInt)` to obtain `UInt?`.
 * @see kotlin.collections.reduceRightOrNull */
fun UIntArray.reduceRightOrNull(operation: (UInt, acc: UInt) -> UInt): UInt?

/** Use `UIntArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun UIntArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `UIntArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun UIntArray.reverse(): Unit

/** Use `UIntArray.reversed()` to obtain `List<UInt>`.
 * @see kotlin.collections.reversed */
fun UIntArray.reversed(): List<UInt>

/** Use `UIntArray.reversedArray()` to obtain `UIntArray`.
 * @see kotlin.collections.reversedArray */
fun UIntArray.reversedArray(): UIntArray

/** Use `UIntArray.runningFold(initial: R, operation: (acc: R, UInt) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> UIntArray.runningFold(initial: R, operation: (acc: R, UInt) -> R): List<R>

/** Use `UIntArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, UInt) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> UIntArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, UInt) -> R): List<R>

/** Use `UIntArray.runningReduce(operation: (acc: UInt, UInt) -> UInt)` to obtain `List<UInt>`.
 * @see kotlin.collections.runningReduce */
fun UIntArray.runningReduce(operation: (acc: UInt, UInt) -> UInt): List<UInt>

/** Use `UIntArray.runningReduceIndexed(operation: (index: Int, acc: UInt, UInt) -> UInt)` to obtain `List<UInt>`.
 * @see kotlin.collections.runningReduceIndexed */
fun UIntArray.runningReduceIndexed(operation: (index: Int, acc: UInt, UInt) -> UInt): List<UInt>

/** Use `UIntArray.scan(initial: R, operation: (acc: R, UInt) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> UIntArray.scan(initial: R, operation: (acc: R, UInt) -> R): List<R>

/** Use `UIntArray.scanIndexed(initial: R, operation: (index: Int, acc: R, UInt) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> UIntArray.scanIndexed(initial: R, operation: (index: Int, acc: R, UInt) -> R): List<R>

/** Use `UIntArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun UIntArray.shuffle(): Unit

/** Use `UIntArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun UIntArray.shuffle(random: Random): Unit

/** Use `UIntArray.single()` to obtain `UInt`.
 * @see kotlin.collections.single */
fun UIntArray.single(): UInt

/** Use `UIntArray.single(predicate: (UInt) -> Boolean)` to obtain `UInt`.
 * @see kotlin.collections.single */
fun UIntArray.single(predicate: (UInt) -> Boolean): UInt

/** Use `UIntArray.singleOrNull()` to obtain `UInt?`.
 * @see kotlin.collections.singleOrNull */
fun UIntArray.singleOrNull(): UInt?

/** Use `UIntArray.singleOrNull(predicate: (UInt) -> Boolean)` to obtain `UInt?`.
 * @see kotlin.collections.singleOrNull */
fun UIntArray.singleOrNull(predicate: (UInt) -> Boolean): UInt?

/** Use `UIntArray.slice(indices: IntRange)` to obtain `List<UInt>`.
 * @see kotlin.collections.slice */
fun UIntArray.slice(indices: IntRange): List<UInt>

/** Use `UIntArray.slice(indices: Iterable<Int>)` to obtain `List<UInt>`.
 * @see kotlin.collections.slice */
fun UIntArray.slice(indices: Iterable<Int>): List<UInt>

/** Use `UIntArray.sliceArray(indices: Collection<Int>)` to obtain `UIntArray`.
 * @see kotlin.collections.sliceArray */
fun UIntArray.sliceArray(indices: Collection<Int>): UIntArray

/** Use `UIntArray.sliceArray(indices: IntRange)` to obtain `UIntArray`.
 * @see kotlin.collections.sliceArray */
fun UIntArray.sliceArray(indices: IntRange): UIntArray

/** Use `UIntArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun UIntArray.sort(): Unit

/** Use `UIntArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun UIntArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `UIntArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun UIntArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `UIntArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun UIntArray.sortDescending(): Unit

/** Use `UIntArray.sorted()` to obtain `List<UInt>`.
 * @see kotlin.collections.sorted */
fun UIntArray.sorted(): List<UInt>

/** Use `UIntArray.sortedArray()` to obtain `UIntArray`.
 * @see kotlin.collections.sortedArray */
fun UIntArray.sortedArray(): UIntArray

/** Use `UIntArray.sortedArrayDescending()` to obtain `UIntArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun UIntArray.sortedArrayDescending(): UIntArray

/** Use `UIntArray.sortedDescending()` to obtain `List<UInt>`.
 * @see kotlin.collections.sortedDescending */
fun UIntArray.sortedDescending(): List<UInt>

/** Use `UIntArray.sum()` to obtain `UInt`.
 * @see kotlin.collections.sum */
fun UIntArray.sum(): UInt

/** Use `UIntArray.sumBy(selector: (UInt) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumBy */
fun UIntArray.sumBy(selector: (UInt) -> UInt): UInt

/** Use `UIntArray.sumByDouble(selector: (UInt) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun UIntArray.sumByDouble(selector: (UInt) -> Double): Double

/** Use `UIntArray.sumOf(selector: (UInt) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> Double): Double

/** Use `UIntArray.sumOf(selector: (UInt) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> Int): Int

/** Use `UIntArray.sumOf(selector: (UInt) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> Long): Long

/** Use `UIntArray.sumOf(selector: (UInt) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> UInt): UInt

/** Use `UIntArray.sumOf(selector: (UInt) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> ULong): ULong

/** Use `UIntArray.sumOf(selector: (UInt) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> BigDecimal): BigDecimal

/** Use `UIntArray.sumOf(selector: (UInt) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun UIntArray.sumOf(selector: (UInt) -> BigInteger): BigInteger

/** Use `UIntArray.take(n: Int)` to obtain `List<UInt>`.
 * @see kotlin.collections.take */
fun UIntArray.take(n: Int): List<UInt>

/** Use `UIntArray.takeLast(n: Int)` to obtain `List<UInt>`.
 * @see kotlin.collections.takeLast */
fun UIntArray.takeLast(n: Int): List<UInt>

/** Use `UIntArray.takeLastWhile(predicate: (UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.takeLastWhile */
fun UIntArray.takeLastWhile(predicate: (UInt) -> Boolean): List<UInt>

/** Use `UIntArray.takeWhile(predicate: (UInt) -> Boolean)` to obtain `List<UInt>`.
 * @see kotlin.collections.takeWhile */
fun UIntArray.takeWhile(predicate: (UInt) -> Boolean): List<UInt>

/** Returns an array of type IntArray, which is a copy of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toIntArray */
fun UIntArray.toIntArray(): IntArray

/** Use `UIntArray.toTypedArray()` to obtain `Array<UInt>`.
 * @see kotlin.collections.toTypedArray */
fun UIntArray.toTypedArray(): Array<UInt>

/** Use `UIntArray.withIndex()` to obtain `Iterable<IndexedValue<UInt>>`.
 * @see kotlin.collections.withIndex */
fun UIntArray.withIndex(): Iterable<IndexedValue<UInt>>

/** Use `UIntArray.zip(other: Array<out R>)` to obtain `List<Pair<UInt, R>>`.
 * @see kotlin.collections.zip */
fun <R> UIntArray.zip(other: Array<out R>): List<Pair<UInt, R>>

/** Use `UIntArray.zip(other: UIntArray)` to obtain `List<Pair<UInt, UInt>>`.
 * @see kotlin.collections.zip */
fun UIntArray.zip(other: UIntArray): List<Pair<UInt, UInt>>

/** Use `UIntArray.zip(other: Array<out R>, transform: (a: UInt, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> UIntArray.zip(other: Array<out R>, transform: (a: UInt, b: R) -> V): List<V>

/** Use `UIntArray.zip(other: Iterable<R>)` to obtain `List<Pair<UInt, R>>`.
 * @see kotlin.collections.zip */
fun <R> UIntArray.zip(other: Iterable<R>): List<Pair<UInt, R>>

/** Use `UIntArray.zip(other: Iterable<R>, transform: (a: UInt, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> UIntArray.zip(other: Iterable<R>, transform: (a: UInt, b: R) -> V): List<V>

/** Use `UIntArray.zip(other: UIntArray, transform: (a: UInt, b: UInt) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> UIntArray.zip(other: UIntArray, transform: (a: UInt, b: UInt) -> V): List<V>
