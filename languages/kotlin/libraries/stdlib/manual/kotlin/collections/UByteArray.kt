package kotlin.collections

/** Use `UByteArray.all(predicate: (UByte) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun UByteArray.all(predicate: (UByte) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun UByteArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> UByteArray.allDistinctBy(selector: (UByte) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun UByteArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> UByteArray.allEqualBy(selector: (UByte) -> K): Boolean

/** Use `UByteArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun UByteArray.any(): Boolean

/** Use `UByteArray.any(predicate: (UByte) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun UByteArray.any(predicate: (UByte) -> Boolean): Boolean

/** Returns an array of type ByteArray, which is a view of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asByteArray */
fun UByteArray.asByteArray(): ByteArray

/** Use `UByteArray.asList()` to obtain `List<UByte>`.
 * @see kotlin.collections.asList */
fun UByteArray.asList(): List<UByte>

/** Use `UByteArray.associateWith(valueSelector: (UByte) -> V)` to obtain `Map<UByte, V>`.
 * @see kotlin.collections.associateWith */
fun <V> UByteArray.associateWith(valueSelector: (UByte) -> V): Map<UByte, V>

/** Use `UByteArray.associateWithTo(destination: M, valueSelector: (UByte) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in UByte, in V>> UByteArray.associateWithTo(destination: M, valueSelector: (UByte) -> V): M

/** Use `UByteArray.binarySearch(element: UByte, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun UByteArray.binarySearch(element: UByte, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `UByteArray.component1()` to obtain `UByte`.
 * @see kotlin.collections.component1 */
fun UByteArray.component1(): UByte

/** Use `UByteArray.component2()` to obtain `UByte`.
 * @see kotlin.collections.component2 */
fun UByteArray.component2(): UByte

/** Use `UByteArray.component3()` to obtain `UByte`.
 * @see kotlin.collections.component3 */
fun UByteArray.component3(): UByte

/** Use `UByteArray.component4()` to obtain `UByte`.
 * @see kotlin.collections.component4 */
fun UByteArray.component4(): UByte

/** Use `UByteArray.component5()` to obtain `UByte`.
 * @see kotlin.collections.component5 */
fun UByteArray.component5(): UByte

/** Use `UByteArray?.contentEquals(other: UByteArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun UByteArray?.contentEquals(other: UByteArray?): Boolean

/** Use `UByteArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun UByteArray?.contentHashCode(): Int

/** Use `UByteArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun UByteArray?.contentToString(): String

/** Use `UByteArray.copyInto(destination: UByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `UByteArray`.
 * @see kotlin.collections.copyInto */
fun UByteArray.copyInto(destination: UByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): UByteArray

/** Use `UByteArray.copyOf()` to obtain `UByteArray`.
 * @see kotlin.collections.copyOf */
fun UByteArray.copyOf(): UByteArray

/** Use `UByteArray.copyOf(newSize: Int)` to obtain `UByteArray`.
 * @see kotlin.collections.copyOf */
fun UByteArray.copyOf(newSize: Int): UByteArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun UByteArray.copyOf(newSize: Int, init: (Int) -> UByte): UByteArray

/** Use `UByteArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `UByteArray`.
 * @see kotlin.collections.copyOfRange */
fun UByteArray.copyOfRange(fromIndex: Int, toIndex: Int): UByteArray

/** Use `UByteArray.count(predicate: (UByte) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun UByteArray.count(predicate: (UByte) -> Boolean): Int

/** Use `UByteArray.drop(n: Int)` to obtain `List<UByte>`.
 * @see kotlin.collections.drop */
fun UByteArray.drop(n: Int): List<UByte>

/** Use `UByteArray.dropLast(n: Int)` to obtain `List<UByte>`.
 * @see kotlin.collections.dropLast */
fun UByteArray.dropLast(n: Int): List<UByte>

/** Use `UByteArray.dropLastWhile(predicate: (UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.dropLastWhile */
fun UByteArray.dropLastWhile(predicate: (UByte) -> Boolean): List<UByte>

/** Use `UByteArray.dropWhile(predicate: (UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.dropWhile */
fun UByteArray.dropWhile(predicate: (UByte) -> Boolean): List<UByte>

/** Use `UByteArray.elementAt(index: Int)` to obtain `UByte`.
 * @see kotlin.collections.elementAt */
fun UByteArray.elementAt(index: Int): UByte

/** Use `UByteArray.elementAtOrElse(index: Int, defaultValue: (Int) -> UByte)` to obtain `UByte`.
 * @see kotlin.collections.elementAtOrElse */
fun UByteArray.elementAtOrElse(index: Int, defaultValue: (Int) -> UByte): UByte

/** Use `UByteArray.elementAtOrNull(index: Int)` to obtain `UByte?`.
 * @see kotlin.collections.elementAtOrNull */
fun UByteArray.elementAtOrNull(index: Int): UByte?

/** Use `UByteArray.fill(element: UByte, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun UByteArray.fill(element: UByte, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `UByteArray.filter(predicate: (UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.filter */
fun UByteArray.filter(predicate: (UByte) -> Boolean): List<UByte>

/** Use `UByteArray.filterIndexed(predicate: (index: Int, UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.filterIndexed */
fun UByteArray.filterIndexed(predicate: (index: Int, UByte) -> Boolean): List<UByte>

/** Use `UByteArray.filterIndexedTo(destination: C, predicate: (index: Int, UByte) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in UByte>> UByteArray.filterIndexedTo(destination: C, predicate: (index: Int, UByte) -> Boolean): C

/** Use `UByteArray.filterNot(predicate: (UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.filterNot */
fun UByteArray.filterNot(predicate: (UByte) -> Boolean): List<UByte>

/** Use `UByteArray.filterNotTo(destination: C, predicate: (UByte) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in UByte>> UByteArray.filterNotTo(destination: C, predicate: (UByte) -> Boolean): C

/** Use `UByteArray.filterTo(destination: C, predicate: (UByte) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in UByte>> UByteArray.filterTo(destination: C, predicate: (UByte) -> Boolean): C

/** Use `UByteArray.find(predicate: (UByte) -> Boolean)` to obtain `UByte?`.
 * @see kotlin.collections.find */
fun UByteArray.find(predicate: (UByte) -> Boolean): UByte?

/** Use `UByteArray.findLast(predicate: (UByte) -> Boolean)` to obtain `UByte?`.
 * @see kotlin.collections.findLast */
fun UByteArray.findLast(predicate: (UByte) -> Boolean): UByte?

/** Use `UByteArray.first()` to obtain `UByte`.
 * @see kotlin.collections.first */
fun UByteArray.first(): UByte

/** Use `UByteArray.first(predicate: (UByte) -> Boolean)` to obtain `UByte`.
 * @see kotlin.collections.first */
fun UByteArray.first(predicate: (UByte) -> Boolean): UByte

/** Use `UByteArray.firstOrNull()` to obtain `UByte?`.
 * @see kotlin.collections.firstOrNull */
fun UByteArray.firstOrNull(): UByte?

/** Use `UByteArray.firstOrNull(predicate: (UByte) -> Boolean)` to obtain `UByte?`.
 * @see kotlin.collections.firstOrNull */
fun UByteArray.firstOrNull(predicate: (UByte) -> Boolean): UByte?

/** Use `UByteArray.flatMap(transform: (UByte) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> UByteArray.flatMap(transform: (UByte) -> Iterable<R>): List<R>

/** Use `UByteArray.flatMapIndexed(transform: (index: Int, UByte) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> UByteArray.flatMapIndexed(transform: (index: Int, UByte) -> Iterable<R>): List<R>

/** Use `UByteArray.flatMapIndexedTo(destination: C, transform: (index: Int, UByte) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> UByteArray.flatMapIndexedTo(destination: C, transform: (index: Int, UByte) -> Iterable<R>): C

/** Use `UByteArray.flatMapTo(destination: C, transform: (UByte) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> UByteArray.flatMapTo(destination: C, transform: (UByte) -> Iterable<R>): C

/** Use `UByteArray.fold(initial: R, operation: (acc: R, UByte) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> UByteArray.fold(initial: R, operation: (acc: R, UByte) -> R): R

/** Use `UByteArray.foldIndexed(initial: R, operation: (index: Int, acc: R, UByte) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> UByteArray.foldIndexed(initial: R, operation: (index: Int, acc: R, UByte) -> R): R

/** Use `UByteArray.foldRight(initial: R, operation: (UByte, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> UByteArray.foldRight(initial: R, operation: (UByte, acc: R) -> R): R

/** Use `UByteArray.foldRightIndexed(initial: R, operation: (index: Int, UByte, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> UByteArray.foldRightIndexed(initial: R, operation: (index: Int, UByte, acc: R) -> R): R

/** Use `UByteArray.forEach(action: (UByte) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun UByteArray.forEach(action: (UByte) -> Unit): Unit

/** Use `UByteArray.forEachIndexed(action: (index: Int, UByte) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun UByteArray.forEachIndexed(action: (index: Int, UByte) -> Unit): Unit

/** Use `UByteArray.getOrElse(index: Int, defaultValue: (Int) -> UByte)` to obtain `UByte`.
 * @see kotlin.collections.getOrElse */
fun UByteArray.getOrElse(index: Int, defaultValue: (Int) -> UByte): UByte

/** Use `UByteArray.getOrNull(index: Int)` to obtain `UByte?`.
 * @see kotlin.collections.getOrNull */
fun UByteArray.getOrNull(index: Int): UByte?

/** Use `UByteArray.groupBy(keySelector: (UByte) -> K)` to obtain `Map<K, List<UByte>>`.
 * @see kotlin.collections.groupBy */
fun <K> UByteArray.groupBy(keySelector: (UByte) -> K): Map<K, List<UByte>>

/** Use `UByteArray.groupBy(keySelector: (UByte) -> K, valueTransform: (UByte) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> UByteArray.groupBy(keySelector: (UByte) -> K, valueTransform: (UByte) -> V): Map<K, List<V>>

/** Use `UByteArray.groupByTo(destination: M, keySelector: (UByte) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<UByte>>> UByteArray.groupByTo(destination: M, keySelector: (UByte) -> K): M

/** Use `UByteArray.groupByTo(destination: M, keySelector: (UByte) -> K, valueTransform: (UByte) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> UByteArray.groupByTo(destination: M, keySelector: (UByte) -> K, valueTransform: (UByte) -> V): M

/** Use `UByteArray.indexOf(element: UByte)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun UByteArray.indexOf(element: UByte): Int

/** Use `UByteArray.indexOfFirst(predicate: (UByte) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun UByteArray.indexOfFirst(predicate: (UByte) -> Boolean): Int

/** Use `UByteArray.indexOfLast(predicate: (UByte) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun UByteArray.indexOfLast(predicate: (UByte) -> Boolean): Int

/** Use `UByteArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val UByteArray.indices: IntRange

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun UByteArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> UByteArray.isSortedBy(selector: (UByte) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> UByteArray.isSortedByDescending(selector: (UByte) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun UByteArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun UByteArray.isSortedWith(comparator: Comparator<in UByte>): Boolean

/** Use `UByteArray.last()` to obtain `UByte`.
 * @see kotlin.collections.last */
fun UByteArray.last(): UByte

/** Use `UByteArray.last(predicate: (UByte) -> Boolean)` to obtain `UByte`.
 * @see kotlin.collections.last */
fun UByteArray.last(predicate: (UByte) -> Boolean): UByte

/** Use `UByteArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val UByteArray.lastIndex: Int

/** Use `UByteArray.lastIndexOf(element: UByte)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun UByteArray.lastIndexOf(element: UByte): Int

/** Use `UByteArray.lastOrNull()` to obtain `UByte?`.
 * @see kotlin.collections.lastOrNull */
fun UByteArray.lastOrNull(): UByte?

/** Use `UByteArray.lastOrNull(predicate: (UByte) -> Boolean)` to obtain `UByte?`.
 * @see kotlin.collections.lastOrNull */
fun UByteArray.lastOrNull(predicate: (UByte) -> Boolean): UByte?

/** Use `UByteArray.map(transform: (UByte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> UByteArray.map(transform: (UByte) -> R): List<R>

/** Use `UByteArray.mapIndexed(transform: (index: Int, UByte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> UByteArray.mapIndexed(transform: (index: Int, UByte) -> R): List<R>

/** Use `UByteArray.mapIndexedTo(destination: C, transform: (index: Int, UByte) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> UByteArray.mapIndexedTo(destination: C, transform: (index: Int, UByte) -> R): C

/** Use `UByteArray.mapTo(destination: C, transform: (UByte) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> UByteArray.mapTo(destination: C, transform: (UByte) -> R): C

/** Use `UByteArray.max()` to obtain `UByte`.
 * @see kotlin.collections.max */
fun UByteArray.max(): UByte

/** Use `UByteArray.max()` to obtain `UByte?`.
 * @see kotlin.collections.max */
fun UByteArray.max(): UByte?

/** Use `UByteArray.maxBy(selector: (UByte) -> R)` to obtain `UByte`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> UByteArray.maxBy(selector: (UByte) -> R): UByte

/** Use `UByteArray.maxBy(selector: (UByte) -> R)` to obtain `UByte?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> UByteArray.maxBy(selector: (UByte) -> R): UByte?

/** Use `UByteArray.maxByOrNull(selector: (UByte) -> R)` to obtain `UByte?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> UByteArray.maxByOrNull(selector: (UByte) -> R): UByte?

/** Use `UByteArray.maxOf(selector: (UByte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun UByteArray.maxOf(selector: (UByte) -> Double): Double

/** Use `UByteArray.maxOf(selector: (UByte) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun UByteArray.maxOf(selector: (UByte) -> Float): Float

/** Use `UByteArray.maxOf(selector: (UByte) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> UByteArray.maxOf(selector: (UByte) -> R): R

/** Use `UByteArray.maxOfOrNull(selector: (UByte) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun UByteArray.maxOfOrNull(selector: (UByte) -> Double): Double?

/** Use `UByteArray.maxOfOrNull(selector: (UByte) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun UByteArray.maxOfOrNull(selector: (UByte) -> Float): Float?

/** Use `UByteArray.maxOfOrNull(selector: (UByte) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> UByteArray.maxOfOrNull(selector: (UByte) -> R): R?

/** Use `UByteArray.maxOfWith(comparator: Comparator<in R>, selector: (UByte) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> UByteArray.maxOfWith(comparator: Comparator<in R>, selector: (UByte) -> R): R

/** Use `UByteArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (UByte) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> UByteArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (UByte) -> R): R?

/** Use `UByteArray.maxOrNull()` to obtain `UByte?`.
 * @see kotlin.collections.maxOrNull */
fun UByteArray.maxOrNull(): UByte?

/** Use `UByteArray.maxWith(comparator: Comparator<in UByte>)` to obtain `UByte`.
 * @see kotlin.collections.maxWith */
fun UByteArray.maxWith(comparator: Comparator<in UByte>): UByte

/** Use `UByteArray.maxWith(comparator: Comparator<in UByte>)` to obtain `UByte?`.
 * @see kotlin.collections.maxWith */
fun UByteArray.maxWith(comparator: Comparator<in UByte>): UByte?

/** Use `UByteArray.maxWithOrNull(comparator: Comparator<in UByte>)` to obtain `UByte?`.
 * @see kotlin.collections.maxWithOrNull */
fun UByteArray.maxWithOrNull(comparator: Comparator<in UByte>): UByte?

/** Use `UByteArray.min()` to obtain `UByte`.
 * @see kotlin.collections.min */
fun UByteArray.min(): UByte

/** Use `UByteArray.min()` to obtain `UByte?`.
 * @see kotlin.collections.min */
fun UByteArray.min(): UByte?

/** Use `UByteArray.minBy(selector: (UByte) -> R)` to obtain `UByte`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> UByteArray.minBy(selector: (UByte) -> R): UByte

/** Use `UByteArray.minBy(selector: (UByte) -> R)` to obtain `UByte?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> UByteArray.minBy(selector: (UByte) -> R): UByte?

/** Use `UByteArray.minByOrNull(selector: (UByte) -> R)` to obtain `UByte?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> UByteArray.minByOrNull(selector: (UByte) -> R): UByte?

/** Use `UByteArray.minOf(selector: (UByte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun UByteArray.minOf(selector: (UByte) -> Double): Double

/** Use `UByteArray.minOf(selector: (UByte) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun UByteArray.minOf(selector: (UByte) -> Float): Float

/** Use `UByteArray.minOf(selector: (UByte) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> UByteArray.minOf(selector: (UByte) -> R): R

/** Use `UByteArray.minOfOrNull(selector: (UByte) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun UByteArray.minOfOrNull(selector: (UByte) -> Double): Double?

/** Use `UByteArray.minOfOrNull(selector: (UByte) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun UByteArray.minOfOrNull(selector: (UByte) -> Float): Float?

/** Use `UByteArray.minOfOrNull(selector: (UByte) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> UByteArray.minOfOrNull(selector: (UByte) -> R): R?

/** Use `UByteArray.minOfWith(comparator: Comparator<in R>, selector: (UByte) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> UByteArray.minOfWith(comparator: Comparator<in R>, selector: (UByte) -> R): R

/** Use `UByteArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (UByte) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> UByteArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (UByte) -> R): R?

/** Use `UByteArray.minOrNull()` to obtain `UByte?`.
 * @see kotlin.collections.minOrNull */
fun UByteArray.minOrNull(): UByte?

/** Use `UByteArray.minWith(comparator: Comparator<in UByte>)` to obtain `UByte`.
 * @see kotlin.collections.minWith */
fun UByteArray.minWith(comparator: Comparator<in UByte>): UByte

/** Use `UByteArray.minWith(comparator: Comparator<in UByte>)` to obtain `UByte?`.
 * @see kotlin.collections.minWith */
fun UByteArray.minWith(comparator: Comparator<in UByte>): UByte?

/** Use `UByteArray.minWithOrNull(comparator: Comparator<in UByte>)` to obtain `UByte?`.
 * @see kotlin.collections.minWithOrNull */
fun UByteArray.minWithOrNull(comparator: Comparator<in UByte>): UByte?

/** Use `UByteArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun UByteArray.none(): Boolean

/** Use `UByteArray.none(predicate: (UByte) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun UByteArray.none(predicate: (UByte) -> Boolean): Boolean

/** Use `UByteArray.onEach(action: (UByte) -> Unit)` to obtain `UByteArray`.
 * @see kotlin.collections.onEach */
fun UByteArray.onEach(action: (UByte) -> Unit): UByteArray

/** Use `UByteArray.onEachIndexed(action: (index: Int, UByte) -> Unit)` to obtain `UByteArray`.
 * @see kotlin.collections.onEachIndexed */
fun UByteArray.onEachIndexed(action: (index: Int, UByte) -> Unit): UByteArray

/** Use `UByteArray.plus(element: UByte)` to obtain `UByteArray`.
 * @see kotlin.collections.plus */
fun UByteArray.plus(element: UByte): UByteArray

/** Use `UByteArray.plus(elements: Collection<UByte>)` to obtain `UByteArray`.
 * @see kotlin.collections.plus */
fun UByteArray.plus(elements: Collection<UByte>): UByteArray

/** Use `UByteArray.plus(elements: UByteArray)` to obtain `UByteArray`.
 * @see kotlin.collections.plus */
fun UByteArray.plus(elements: UByteArray): UByteArray

/** Use `UByteArray.random()` to obtain `UByte`.
 * @see kotlin.collections.random */
fun UByteArray.random(): UByte

/** Use `UByteArray.random(random: Random)` to obtain `UByte`.
 * @see kotlin.collections.random */
fun UByteArray.random(random: Random): UByte

/** Use `UByteArray.randomOrNull()` to obtain `UByte?`.
 * @see kotlin.collections.randomOrNull */
fun UByteArray.randomOrNull(): UByte?

/** Use `UByteArray.randomOrNull(random: Random)` to obtain `UByte?`.
 * @see kotlin.collections.randomOrNull */
fun UByteArray.randomOrNull(random: Random): UByte?

/** Use `UByteArray.reduce(operation: (acc: UByte, UByte) -> UByte)` to obtain `UByte`.
 * @see kotlin.collections.reduce */
fun UByteArray.reduce(operation: (acc: UByte, UByte) -> UByte): UByte

/** Use `UByteArray.reduceIndexed(operation: (index: Int, acc: UByte, UByte) -> UByte)` to obtain `UByte`.
 * @see kotlin.collections.reduceIndexed */
fun UByteArray.reduceIndexed(operation: (index: Int, acc: UByte, UByte) -> UByte): UByte

/** Use `UByteArray.reduceIndexedOrNull(operation: (index: Int, acc: UByte, UByte) -> UByte)` to obtain `UByte?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun UByteArray.reduceIndexedOrNull(operation: (index: Int, acc: UByte, UByte) -> UByte): UByte?

/** Use `UByteArray.reduceOrNull(operation: (acc: UByte, UByte) -> UByte)` to obtain `UByte?`.
 * @see kotlin.collections.reduceOrNull */
fun UByteArray.reduceOrNull(operation: (acc: UByte, UByte) -> UByte): UByte?

/** Use `UByteArray.reduceRight(operation: (UByte, acc: UByte) -> UByte)` to obtain `UByte`.
 * @see kotlin.collections.reduceRight */
fun UByteArray.reduceRight(operation: (UByte, acc: UByte) -> UByte): UByte

/** Use `UByteArray.reduceRightIndexed(operation: (index: Int, UByte, acc: UByte) -> UByte)` to obtain `UByte`.
 * @see kotlin.collections.reduceRightIndexed */
fun UByteArray.reduceRightIndexed(operation: (index: Int, UByte, acc: UByte) -> UByte): UByte

/** Use `UByteArray.reduceRightIndexedOrNull(operation: (index: Int, UByte, acc: UByte) -> UByte)` to obtain `UByte?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun UByteArray.reduceRightIndexedOrNull(operation: (index: Int, UByte, acc: UByte) -> UByte): UByte?

/** Use `UByteArray.reduceRightOrNull(operation: (UByte, acc: UByte) -> UByte)` to obtain `UByte?`.
 * @see kotlin.collections.reduceRightOrNull */
fun UByteArray.reduceRightOrNull(operation: (UByte, acc: UByte) -> UByte): UByte?

/** Use `UByteArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun UByteArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `UByteArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun UByteArray.reverse(): Unit

/** Use `UByteArray.reversed()` to obtain `List<UByte>`.
 * @see kotlin.collections.reversed */
fun UByteArray.reversed(): List<UByte>

/** Use `UByteArray.reversedArray()` to obtain `UByteArray`.
 * @see kotlin.collections.reversedArray */
fun UByteArray.reversedArray(): UByteArray

/** Use `UByteArray.runningFold(initial: R, operation: (acc: R, UByte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> UByteArray.runningFold(initial: R, operation: (acc: R, UByte) -> R): List<R>

/** Use `UByteArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, UByte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> UByteArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, UByte) -> R): List<R>

/** Use `UByteArray.runningReduce(operation: (acc: UByte, UByte) -> UByte)` to obtain `List<UByte>`.
 * @see kotlin.collections.runningReduce */
fun UByteArray.runningReduce(operation: (acc: UByte, UByte) -> UByte): List<UByte>

/** Use `UByteArray.runningReduceIndexed(operation: (index: Int, acc: UByte, UByte) -> UByte)` to obtain `List<UByte>`.
 * @see kotlin.collections.runningReduceIndexed */
fun UByteArray.runningReduceIndexed(operation: (index: Int, acc: UByte, UByte) -> UByte): List<UByte>

/** Use `UByteArray.scan(initial: R, operation: (acc: R, UByte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> UByteArray.scan(initial: R, operation: (acc: R, UByte) -> R): List<R>

/** Use `UByteArray.scanIndexed(initial: R, operation: (index: Int, acc: R, UByte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> UByteArray.scanIndexed(initial: R, operation: (index: Int, acc: R, UByte) -> R): List<R>

/** Use `UByteArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun UByteArray.shuffle(): Unit

/** Use `UByteArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun UByteArray.shuffle(random: Random): Unit

/** Use `UByteArray.single()` to obtain `UByte`.
 * @see kotlin.collections.single */
fun UByteArray.single(): UByte

/** Use `UByteArray.single(predicate: (UByte) -> Boolean)` to obtain `UByte`.
 * @see kotlin.collections.single */
fun UByteArray.single(predicate: (UByte) -> Boolean): UByte

/** Use `UByteArray.singleOrNull()` to obtain `UByte?`.
 * @see kotlin.collections.singleOrNull */
fun UByteArray.singleOrNull(): UByte?

/** Use `UByteArray.singleOrNull(predicate: (UByte) -> Boolean)` to obtain `UByte?`.
 * @see kotlin.collections.singleOrNull */
fun UByteArray.singleOrNull(predicate: (UByte) -> Boolean): UByte?

/** Use `UByteArray.slice(indices: IntRange)` to obtain `List<UByte>`.
 * @see kotlin.collections.slice */
fun UByteArray.slice(indices: IntRange): List<UByte>

/** Use `UByteArray.slice(indices: Iterable<Int>)` to obtain `List<UByte>`.
 * @see kotlin.collections.slice */
fun UByteArray.slice(indices: Iterable<Int>): List<UByte>

/** Use `UByteArray.sliceArray(indices: Collection<Int>)` to obtain `UByteArray`.
 * @see kotlin.collections.sliceArray */
fun UByteArray.sliceArray(indices: Collection<Int>): UByteArray

/** Use `UByteArray.sliceArray(indices: IntRange)` to obtain `UByteArray`.
 * @see kotlin.collections.sliceArray */
fun UByteArray.sliceArray(indices: IntRange): UByteArray

/** Use `UByteArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun UByteArray.sort(): Unit

/** Use `UByteArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun UByteArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `UByteArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun UByteArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `UByteArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun UByteArray.sortDescending(): Unit

/** Use `UByteArray.sorted()` to obtain `List<UByte>`.
 * @see kotlin.collections.sorted */
fun UByteArray.sorted(): List<UByte>

/** Use `UByteArray.sortedArray()` to obtain `UByteArray`.
 * @see kotlin.collections.sortedArray */
fun UByteArray.sortedArray(): UByteArray

/** Use `UByteArray.sortedArrayDescending()` to obtain `UByteArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun UByteArray.sortedArrayDescending(): UByteArray

/** Use `UByteArray.sortedDescending()` to obtain `List<UByte>`.
 * @see kotlin.collections.sortedDescending */
fun UByteArray.sortedDescending(): List<UByte>

/** Use `UByteArray.sum()` to obtain `UInt`.
 * @see kotlin.collections.sum */
fun UByteArray.sum(): UInt

/** Use `UByteArray.sumBy(selector: (UByte) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumBy */
fun UByteArray.sumBy(selector: (UByte) -> UInt): UInt

/** Use `UByteArray.sumByDouble(selector: (UByte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun UByteArray.sumByDouble(selector: (UByte) -> Double): Double

/** Use `UByteArray.sumOf(selector: (UByte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> Double): Double

/** Use `UByteArray.sumOf(selector: (UByte) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> Int): Int

/** Use `UByteArray.sumOf(selector: (UByte) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> Long): Long

/** Use `UByteArray.sumOf(selector: (UByte) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> UInt): UInt

/** Use `UByteArray.sumOf(selector: (UByte) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> ULong): ULong

/** Use `UByteArray.sumOf(selector: (UByte) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> BigDecimal): BigDecimal

/** Use `UByteArray.sumOf(selector: (UByte) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun UByteArray.sumOf(selector: (UByte) -> BigInteger): BigInteger

/** Use `UByteArray.take(n: Int)` to obtain `List<UByte>`.
 * @see kotlin.collections.take */
fun UByteArray.take(n: Int): List<UByte>

/** Use `UByteArray.takeLast(n: Int)` to obtain `List<UByte>`.
 * @see kotlin.collections.takeLast */
fun UByteArray.takeLast(n: Int): List<UByte>

/** Use `UByteArray.takeLastWhile(predicate: (UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.takeLastWhile */
fun UByteArray.takeLastWhile(predicate: (UByte) -> Boolean): List<UByte>

/** Use `UByteArray.takeWhile(predicate: (UByte) -> Boolean)` to obtain `List<UByte>`.
 * @see kotlin.collections.takeWhile */
fun UByteArray.takeWhile(predicate: (UByte) -> Boolean): List<UByte>

/** Returns an array of type ByteArray, which is a copy of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toByteArray */
fun UByteArray.toByteArray(): ByteArray

/** Use `UByteArray.toTypedArray()` to obtain `Array<UByte>`.
 * @see kotlin.collections.toTypedArray */
fun UByteArray.toTypedArray(): Array<UByte>

/** Use `UByteArray.withIndex()` to obtain `Iterable<IndexedValue<UByte>>`.
 * @see kotlin.collections.withIndex */
fun UByteArray.withIndex(): Iterable<IndexedValue<UByte>>

/** Use `UByteArray.zip(other: Array<out R>)` to obtain `List<Pair<UByte, R>>`.
 * @see kotlin.collections.zip */
fun <R> UByteArray.zip(other: Array<out R>): List<Pair<UByte, R>>

/** Use `UByteArray.zip(other: UByteArray)` to obtain `List<Pair<UByte, UByte>>`.
 * @see kotlin.collections.zip */
fun UByteArray.zip(other: UByteArray): List<Pair<UByte, UByte>>

/** Use `UByteArray.zip(other: Array<out R>, transform: (a: UByte, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> UByteArray.zip(other: Array<out R>, transform: (a: UByte, b: R) -> V): List<V>

/** Use `UByteArray.zip(other: Iterable<R>)` to obtain `List<Pair<UByte, R>>`.
 * @see kotlin.collections.zip */
fun <R> UByteArray.zip(other: Iterable<R>): List<Pair<UByte, R>>

/** Use `UByteArray.zip(other: Iterable<R>, transform: (a: UByte, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> UByteArray.zip(other: Iterable<R>, transform: (a: UByte, b: R) -> V): List<V>

/** Use `UByteArray.zip(other: UByteArray, transform: (a: UByte, b: UByte) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> UByteArray.zip(other: UByteArray, transform: (a: UByte, b: UByte) -> V): List<V>
