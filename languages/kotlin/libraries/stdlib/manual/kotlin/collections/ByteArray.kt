package kotlin.collections

/** Use `ByteArray.all(predicate: (Byte) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun ByteArray.all(predicate: (Byte) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun ByteArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> ByteArray.allDistinctBy(selector: (Byte) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun ByteArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> ByteArray.allEqualBy(selector: (Byte) -> K): Boolean

/** Use `ByteArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun ByteArray.any(): Boolean

/** Use `ByteArray.any(predicate: (Byte) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun ByteArray.any(predicate: (Byte) -> Boolean): Boolean

/** Use `ByteArray.asIterable()` to obtain `Iterable<Byte>`.
 * @see kotlin.collections.asIterable */
fun ByteArray.asIterable(): Iterable<Byte>

/** Use `ByteArray.asList()` to obtain `List<Byte>`.
 * @see kotlin.collections.asList */
fun ByteArray.asList(): List<Byte>

/** Use `ByteArray.asSequence()` to obtain `Sequence<Byte>`.
 * @see kotlin.collections.asSequence */
fun ByteArray.asSequence(): Sequence<Byte>

/** Use `ByteArray.associate(transform: (Byte) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> ByteArray.associate(transform: (Byte) -> Pair<K, V>): Map<K, V>

/** Use `ByteArray.associateBy(keySelector: (Byte) -> K)` to obtain `Map<K, Byte>`.
 * @see kotlin.collections.associateBy */
fun <K> ByteArray.associateBy(keySelector: (Byte) -> K): Map<K, Byte>

/** Use `ByteArray.associateBy(keySelector: (Byte) -> K, valueTransform: (Byte) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> ByteArray.associateBy(keySelector: (Byte) -> K, valueTransform: (Byte) -> V): Map<K, V>

/** Use `ByteArray.associateByTo(destination: M, keySelector: (Byte) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Byte>> ByteArray.associateByTo(destination: M, keySelector: (Byte) -> K): M

/** Use `ByteArray.associateByTo(destination: M, keySelector: (Byte) -> K, valueTransform: (Byte) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> ByteArray.associateByTo(destination: M, keySelector: (Byte) -> K, valueTransform: (Byte) -> V): M

/** Use `ByteArray.associateTo(destination: M, transform: (Byte) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> ByteArray.associateTo(destination: M, transform: (Byte) -> Pair<K, V>): M

/** Use `ByteArray.associateWith(valueSelector: (Byte) -> V)` to obtain `Map<Byte, V>`.
 * @see kotlin.collections.associateWith */
fun <V> ByteArray.associateWith(valueSelector: (Byte) -> V): Map<Byte, V>

/** Use `ByteArray.associateWithTo(destination: M, valueSelector: (Byte) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Byte, in V>> ByteArray.associateWithTo(destination: M, valueSelector: (Byte) -> V): M

/** Returns an array of type UByteArray, which is a view of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asUByteArray */
fun ByteArray.asUByteArray(): UByteArray

/** Use `ByteArray.average()` to obtain `Double`.
 * @see kotlin.collections.average */
fun ByteArray.average(): Double

/** Use `ByteArray.binarySearch(element: Byte, fromIndex: Int = 0, toIndex: Int = size)` to obtain `Int`.
 * @see kotlin.collections.binarySearch */
fun ByteArray.binarySearch(element: Byte, fromIndex: Int = 0, toIndex: Int = size): Int

/** Use `ByteArray.component1()` to obtain `Byte`.
 * @see kotlin.collections.component1 */
fun ByteArray.component1(): Byte

/** Use `ByteArray.component2()` to obtain `Byte`.
 * @see kotlin.collections.component2 */
fun ByteArray.component2(): Byte

/** Use `ByteArray.component3()` to obtain `Byte`.
 * @see kotlin.collections.component3 */
fun ByteArray.component3(): Byte

/** Use `ByteArray.component4()` to obtain `Byte`.
 * @see kotlin.collections.component4 */
fun ByteArray.component4(): Byte

/** Use `ByteArray.component5()` to obtain `Byte`.
 * @see kotlin.collections.component5 */
fun ByteArray.component5(): Byte

/** Use `ByteArray.contains(element: Byte)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun ByteArray.contains(element: Byte): Boolean

/** Use `ByteArray?.contentEquals(other: ByteArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun ByteArray?.contentEquals(other: ByteArray?): Boolean

/** Use `ByteArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun ByteArray?.contentHashCode(): Int

/** Use `ByteArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun ByteArray?.contentToString(): String

/** Use `ByteArray.copyInto(destination: ByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `ByteArray`.
 * @see kotlin.collections.copyInto */
fun ByteArray.copyInto(destination: ByteArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): ByteArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun ByteArray.copyOf(newSize: Int, init: (Int) -> Byte): ByteArray

/** Use `ByteArray.copyOf()` to obtain `ByteArray`.
 * @see kotlin.collections.copyOf */
fun ByteArray.copyOf(): ByteArray

/** Use `ByteArray.copyOf(newSize: Int)` to obtain `ByteArray`.
 * @see kotlin.collections.copyOf */
fun ByteArray.copyOf(newSize: Int): ByteArray

/** Use `ByteArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `ByteArray`.
 * @see kotlin.collections.copyOfRange */
fun ByteArray.copyOfRange(fromIndex: Int, toIndex: Int): ByteArray

/** Use `ByteArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun ByteArray.count(): Int

/** Use `ByteArray.count(predicate: (Byte) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun ByteArray.count(predicate: (Byte) -> Boolean): Int

/** Use `ByteArray.distinct()` to obtain `List<Byte>`.
 * @see kotlin.collections.distinct */
fun ByteArray.distinct(): List<Byte>

/** Use `ByteArray.distinctBy(selector: (Byte) -> K)` to obtain `List<Byte>`.
 * @see kotlin.collections.distinctBy */
fun <K> ByteArray.distinctBy(selector: (Byte) -> K): List<Byte>

/** Use `ByteArray.drop(n: Int)` to obtain `List<Byte>`.
 * @see kotlin.collections.drop */
fun ByteArray.drop(n: Int): List<Byte>

/** Use `ByteArray.dropLast(n: Int)` to obtain `List<Byte>`.
 * @see kotlin.collections.dropLast */
fun ByteArray.dropLast(n: Int): List<Byte>

/** Use `ByteArray.dropLastWhile(predicate: (Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.dropLastWhile */
fun ByteArray.dropLastWhile(predicate: (Byte) -> Boolean): List<Byte>

/** Use `ByteArray.dropWhile(predicate: (Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.dropWhile */
fun ByteArray.dropWhile(predicate: (Byte) -> Boolean): List<Byte>

/** Use `ByteArray.elementAt(index: Int)` to obtain `Byte`.
 * @see kotlin.collections.elementAt */
fun ByteArray.elementAt(index: Int): Byte

/** Use `ByteArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Byte)` to obtain `Byte`.
 * @see kotlin.collections.elementAtOrElse */
fun ByteArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Byte): Byte

/** Use `ByteArray.elementAtOrNull(index: Int)` to obtain `Byte?`.
 * @see kotlin.collections.elementAtOrNull */
fun ByteArray.elementAtOrNull(index: Int): Byte?

/** Use `ByteArray.fill(element: Byte, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun ByteArray.fill(element: Byte, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `ByteArray.filter(predicate: (Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.filter */
fun ByteArray.filter(predicate: (Byte) -> Boolean): List<Byte>

/** Use `ByteArray.filterIndexed(predicate: (index: Int, Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.filterIndexed */
fun ByteArray.filterIndexed(predicate: (index: Int, Byte) -> Boolean): List<Byte>

/** Use `ByteArray.filterIndexedTo(destination: C, predicate: (index: Int, Byte) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Byte>> ByteArray.filterIndexedTo(destination: C, predicate: (index: Int, Byte) -> Boolean): C

/** Use `ByteArray.filterNot(predicate: (Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.filterNot */
fun ByteArray.filterNot(predicate: (Byte) -> Boolean): List<Byte>

/** Use `ByteArray.filterNotTo(destination: C, predicate: (Byte) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Byte>> ByteArray.filterNotTo(destination: C, predicate: (Byte) -> Boolean): C

/** Use `ByteArray.filterTo(destination: C, predicate: (Byte) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Byte>> ByteArray.filterTo(destination: C, predicate: (Byte) -> Boolean): C

/** Use `ByteArray.find(predicate: (Byte) -> Boolean)` to obtain `Byte?`.
 * @see kotlin.collections.find */
fun ByteArray.find(predicate: (Byte) -> Boolean): Byte?

/** Use `ByteArray.findLast(predicate: (Byte) -> Boolean)` to obtain `Byte?`.
 * @see kotlin.collections.findLast */
fun ByteArray.findLast(predicate: (Byte) -> Boolean): Byte?

/** Use `ByteArray.first()` to obtain `Byte`.
 * @see kotlin.collections.first */
fun ByteArray.first(): Byte

/** Use `ByteArray.first(predicate: (Byte) -> Boolean)` to obtain `Byte`.
 * @see kotlin.collections.first */
fun ByteArray.first(predicate: (Byte) -> Boolean): Byte

/** Use `ByteArray.firstOrNull()` to obtain `Byte?`.
 * @see kotlin.collections.firstOrNull */
fun ByteArray.firstOrNull(): Byte?

/** Use `ByteArray.firstOrNull(predicate: (Byte) -> Boolean)` to obtain `Byte?`.
 * @see kotlin.collections.firstOrNull */
fun ByteArray.firstOrNull(predicate: (Byte) -> Boolean): Byte?

/** Use `ByteArray.flatMap(transform: (Byte) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> ByteArray.flatMap(transform: (Byte) -> Iterable<R>): List<R>

/** Use `ByteArray.flatMapIndexed(transform: (index: Int, Byte) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> ByteArray.flatMapIndexed(transform: (index: Int, Byte) -> Iterable<R>): List<R>

/** Use `ByteArray.flatMapIndexedTo(destination: C, transform: (index: Int, Byte) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> ByteArray.flatMapIndexedTo(destination: C, transform: (index: Int, Byte) -> Iterable<R>): C

/** Use `ByteArray.flatMapTo(destination: C, transform: (Byte) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> ByteArray.flatMapTo(destination: C, transform: (Byte) -> Iterable<R>): C

/** Use `ByteArray.fold(initial: R, operation: (acc: R, Byte) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> ByteArray.fold(initial: R, operation: (acc: R, Byte) -> R): R

/** Use `ByteArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Byte) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> ByteArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Byte) -> R): R

/** Use `ByteArray.foldRight(initial: R, operation: (Byte, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> ByteArray.foldRight(initial: R, operation: (Byte, acc: R) -> R): R

/** Use `ByteArray.foldRightIndexed(initial: R, operation: (index: Int, Byte, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> ByteArray.foldRightIndexed(initial: R, operation: (index: Int, Byte, acc: R) -> R): R

/** Use `ByteArray.forEach(action: (Byte) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun ByteArray.forEach(action: (Byte) -> Unit): Unit

/** Use `ByteArray.forEachIndexed(action: (index: Int, Byte) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun ByteArray.forEachIndexed(action: (index: Int, Byte) -> Unit): Unit

/** Use `ByteArray.getOrElse(index: Int, defaultValue: (Int) -> Byte)` to obtain `Byte`.
 * @see kotlin.collections.getOrElse */
fun ByteArray.getOrElse(index: Int, defaultValue: (Int) -> Byte): Byte

/** Use `ByteArray.getOrNull(index: Int)` to obtain `Byte?`.
 * @see kotlin.collections.getOrNull */
fun ByteArray.getOrNull(index: Int): Byte?

/** Use `ByteArray.groupBy(keySelector: (Byte) -> K)` to obtain `Map<K, List<Byte>>`.
 * @see kotlin.collections.groupBy */
fun <K> ByteArray.groupBy(keySelector: (Byte) -> K): Map<K, List<Byte>>

/** Use `ByteArray.groupBy(keySelector: (Byte) -> K, valueTransform: (Byte) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> ByteArray.groupBy(keySelector: (Byte) -> K, valueTransform: (Byte) -> V): Map<K, List<V>>

/** Use `ByteArray.groupByTo(destination: M, keySelector: (Byte) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Byte>>> ByteArray.groupByTo(destination: M, keySelector: (Byte) -> K): M

/** Use `ByteArray.groupByTo(destination: M, keySelector: (Byte) -> K, valueTransform: (Byte) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> ByteArray.groupByTo(destination: M, keySelector: (Byte) -> K, valueTransform: (Byte) -> V): M

/** Use `ByteArray.indexOf(element: Byte)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun ByteArray.indexOf(element: Byte): Int

/** Use `ByteArray.indexOfFirst(predicate: (Byte) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun ByteArray.indexOfFirst(predicate: (Byte) -> Boolean): Int

/** Use `ByteArray.indexOfLast(predicate: (Byte) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun ByteArray.indexOfLast(predicate: (Byte) -> Boolean): Int

/** Use `ByteArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val ByteArray.indices: IntRange

/** Use `ByteArray.intersect(other: Iterable<Byte>)` to obtain `Set<Byte>`.
 * @see kotlin.collections.intersect */
fun ByteArray.intersect(other: Iterable<Byte>): Set<Byte>

/** Use `ByteArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun ByteArray.isEmpty(): Boolean

/** Use `ByteArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun ByteArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun ByteArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> ByteArray.isSortedBy(selector: (Byte) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> ByteArray.isSortedByDescending(selector: (Byte) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun ByteArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun ByteArray.isSortedWith(comparator: Comparator<in Byte>): Boolean

/** Use `ByteArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Byte) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> ByteArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Byte) -> CharSequence? = null): A

/** Use `ByteArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Byte) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun ByteArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Byte) -> CharSequence? = null): String

/** Use `ByteArray.last()` to obtain `Byte`.
 * @see kotlin.collections.last */
fun ByteArray.last(): Byte

/** Use `ByteArray.last(predicate: (Byte) -> Boolean)` to obtain `Byte`.
 * @see kotlin.collections.last */
fun ByteArray.last(predicate: (Byte) -> Boolean): Byte

/** Use `ByteArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val ByteArray.lastIndex: Int

/** Use `ByteArray.lastIndexOf(element: Byte)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun ByteArray.lastIndexOf(element: Byte): Int

/** Use `ByteArray.lastOrNull()` to obtain `Byte?`.
 * @see kotlin.collections.lastOrNull */
fun ByteArray.lastOrNull(): Byte?

/** Use `ByteArray.lastOrNull(predicate: (Byte) -> Boolean)` to obtain `Byte?`.
 * @see kotlin.collections.lastOrNull */
fun ByteArray.lastOrNull(predicate: (Byte) -> Boolean): Byte?

/** Use `ByteArray.map(transform: (Byte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> ByteArray.map(transform: (Byte) -> R): List<R>

/** Use `ByteArray.mapIndexed(transform: (index: Int, Byte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> ByteArray.mapIndexed(transform: (index: Int, Byte) -> R): List<R>

/** Use `ByteArray.mapIndexedTo(destination: C, transform: (index: Int, Byte) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> ByteArray.mapIndexedTo(destination: C, transform: (index: Int, Byte) -> R): C

/** Use `ByteArray.mapTo(destination: C, transform: (Byte) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> ByteArray.mapTo(destination: C, transform: (Byte) -> R): C

/** Use `ByteArray.max()` to obtain `Byte`.
 * @see kotlin.collections.max */
fun ByteArray.max(): Byte

/** Use `ByteArray.max()` to obtain `Byte?`.
 * @see kotlin.collections.max */
fun ByteArray.max(): Byte?

/** Use `ByteArray.maxBy(selector: (Byte) -> R)` to obtain `Byte`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> ByteArray.maxBy(selector: (Byte) -> R): Byte

/** Use `ByteArray.maxBy(selector: (Byte) -> R)` to obtain `Byte?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> ByteArray.maxBy(selector: (Byte) -> R): Byte?

/** Use `ByteArray.maxByOrNull(selector: (Byte) -> R)` to obtain `Byte?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> ByteArray.maxByOrNull(selector: (Byte) -> R): Byte?

/** Use `ByteArray.maxOf(selector: (Byte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun ByteArray.maxOf(selector: (Byte) -> Double): Double

/** Use `ByteArray.maxOf(selector: (Byte) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun ByteArray.maxOf(selector: (Byte) -> Float): Float

/** Use `ByteArray.maxOf(selector: (Byte) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> ByteArray.maxOf(selector: (Byte) -> R): R

/** Use `ByteArray.maxOfOrNull(selector: (Byte) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun ByteArray.maxOfOrNull(selector: (Byte) -> Double): Double?

/** Use `ByteArray.maxOfOrNull(selector: (Byte) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun ByteArray.maxOfOrNull(selector: (Byte) -> Float): Float?

/** Use `ByteArray.maxOfOrNull(selector: (Byte) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> ByteArray.maxOfOrNull(selector: (Byte) -> R): R?

/** Use `ByteArray.maxOfWith(comparator: Comparator<in R>, selector: (Byte) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> ByteArray.maxOfWith(comparator: Comparator<in R>, selector: (Byte) -> R): R

/** Use `ByteArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Byte) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> ByteArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Byte) -> R): R?

/** Use `ByteArray.maxOrNull()` to obtain `Byte?`.
 * @see kotlin.collections.maxOrNull */
fun ByteArray.maxOrNull(): Byte?

/** Use `ByteArray.maxWith(comparator: Comparator<in Byte>)` to obtain `Byte`.
 * @see kotlin.collections.maxWith */
fun ByteArray.maxWith(comparator: Comparator<in Byte>): Byte

/** Use `ByteArray.maxWith(comparator: Comparator<in Byte>)` to obtain `Byte?`.
 * @see kotlin.collections.maxWith */
fun ByteArray.maxWith(comparator: Comparator<in Byte>): Byte?

/** Use `ByteArray.maxWithOrNull(comparator: Comparator<in Byte>)` to obtain `Byte?`.
 * @see kotlin.collections.maxWithOrNull */
fun ByteArray.maxWithOrNull(comparator: Comparator<in Byte>): Byte?

/** Use `ByteArray.min()` to obtain `Byte`.
 * @see kotlin.collections.min */
fun ByteArray.min(): Byte

/** Use `ByteArray.min()` to obtain `Byte?`.
 * @see kotlin.collections.min */
fun ByteArray.min(): Byte?

/** Use `ByteArray.minBy(selector: (Byte) -> R)` to obtain `Byte`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> ByteArray.minBy(selector: (Byte) -> R): Byte

/** Use `ByteArray.minBy(selector: (Byte) -> R)` to obtain `Byte?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> ByteArray.minBy(selector: (Byte) -> R): Byte?

/** Use `ByteArray.minByOrNull(selector: (Byte) -> R)` to obtain `Byte?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> ByteArray.minByOrNull(selector: (Byte) -> R): Byte?

/** Use `ByteArray.minOf(selector: (Byte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun ByteArray.minOf(selector: (Byte) -> Double): Double

/** Use `ByteArray.minOf(selector: (Byte) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun ByteArray.minOf(selector: (Byte) -> Float): Float

/** Use `ByteArray.minOf(selector: (Byte) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> ByteArray.minOf(selector: (Byte) -> R): R

/** Use `ByteArray.minOfOrNull(selector: (Byte) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun ByteArray.minOfOrNull(selector: (Byte) -> Double): Double?

/** Use `ByteArray.minOfOrNull(selector: (Byte) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun ByteArray.minOfOrNull(selector: (Byte) -> Float): Float?

/** Use `ByteArray.minOfOrNull(selector: (Byte) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> ByteArray.minOfOrNull(selector: (Byte) -> R): R?

/** Use `ByteArray.minOfWith(comparator: Comparator<in R>, selector: (Byte) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> ByteArray.minOfWith(comparator: Comparator<in R>, selector: (Byte) -> R): R

/** Use `ByteArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Byte) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> ByteArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Byte) -> R): R?

/** Use `ByteArray.minOrNull()` to obtain `Byte?`.
 * @see kotlin.collections.minOrNull */
fun ByteArray.minOrNull(): Byte?

/** Use `ByteArray.minWith(comparator: Comparator<in Byte>)` to obtain `Byte`.
 * @see kotlin.collections.minWith */
fun ByteArray.minWith(comparator: Comparator<in Byte>): Byte

/** Use `ByteArray.minWith(comparator: Comparator<in Byte>)` to obtain `Byte?`.
 * @see kotlin.collections.minWith */
fun ByteArray.minWith(comparator: Comparator<in Byte>): Byte?

/** Use `ByteArray.minWithOrNull(comparator: Comparator<in Byte>)` to obtain `Byte?`.
 * @see kotlin.collections.minWithOrNull */
fun ByteArray.minWithOrNull(comparator: Comparator<in Byte>): Byte?

/** Use `ByteArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun ByteArray.none(): Boolean

/** Use `ByteArray.none(predicate: (Byte) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun ByteArray.none(predicate: (Byte) -> Boolean): Boolean

/** Use `ByteArray.onEach(action: (Byte) -> Unit)` to obtain `ByteArray`.
 * @see kotlin.collections.onEach */
fun ByteArray.onEach(action: (Byte) -> Unit): ByteArray

/** Use `ByteArray.onEachIndexed(action: (index: Int, Byte) -> Unit)` to obtain `ByteArray`.
 * @see kotlin.collections.onEachIndexed */
fun ByteArray.onEachIndexed(action: (index: Int, Byte) -> Unit): ByteArray

/** Use `ByteArray.partition(predicate: (Byte) -> Boolean)` to obtain `Pair<List<Byte>, List<Byte>>`.
 * @see kotlin.collections.partition */
fun ByteArray.partition(predicate: (Byte) -> Boolean): Pair<List<Byte>, List<Byte>>

/** Use `ByteArray.plus(element: Byte)` to obtain `ByteArray`.
 * @see kotlin.collections.plus */
fun ByteArray.plus(element: Byte): ByteArray

/** Use `ByteArray.plus(elements: Collection<Byte>)` to obtain `ByteArray`.
 * @see kotlin.collections.plus */
fun ByteArray.plus(elements: Collection<Byte>): ByteArray

/** Use `ByteArray.plus(elements: ByteArray)` to obtain `ByteArray`.
 * @see kotlin.collections.plus */
fun ByteArray.plus(elements: ByteArray): ByteArray

/** Use `ByteArray.random()` to obtain `Byte`.
 * @see kotlin.collections.random */
fun ByteArray.random(): Byte

/** Use `ByteArray.random(random: Random)` to obtain `Byte`.
 * @see kotlin.collections.random */
fun ByteArray.random(random: Random): Byte

/** Use `ByteArray.randomOrNull()` to obtain `Byte?`.
 * @see kotlin.collections.randomOrNull */
fun ByteArray.randomOrNull(): Byte?

/** Use `ByteArray.randomOrNull(random: Random)` to obtain `Byte?`.
 * @see kotlin.collections.randomOrNull */
fun ByteArray.randomOrNull(random: Random): Byte?

/** Use `ByteArray.reduce(operation: (acc: Byte, Byte) -> Byte)` to obtain `Byte`.
 * @see kotlin.collections.reduce */
fun ByteArray.reduce(operation: (acc: Byte, Byte) -> Byte): Byte

/** Use `ByteArray.reduceIndexed(operation: (index: Int, acc: Byte, Byte) -> Byte)` to obtain `Byte`.
 * @see kotlin.collections.reduceIndexed */
fun ByteArray.reduceIndexed(operation: (index: Int, acc: Byte, Byte) -> Byte): Byte

/** Use `ByteArray.reduceIndexedOrNull(operation: (index: Int, acc: Byte, Byte) -> Byte)` to obtain `Byte?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun ByteArray.reduceIndexedOrNull(operation: (index: Int, acc: Byte, Byte) -> Byte): Byte?

/** Use `ByteArray.reduceOrNull(operation: (acc: Byte, Byte) -> Byte)` to obtain `Byte?`.
 * @see kotlin.collections.reduceOrNull */
fun ByteArray.reduceOrNull(operation: (acc: Byte, Byte) -> Byte): Byte?

/** Use `ByteArray.reduceRight(operation: (Byte, acc: Byte) -> Byte)` to obtain `Byte`.
 * @see kotlin.collections.reduceRight */
fun ByteArray.reduceRight(operation: (Byte, acc: Byte) -> Byte): Byte

/** Use `ByteArray.reduceRightIndexed(operation: (index: Int, Byte, acc: Byte) -> Byte)` to obtain `Byte`.
 * @see kotlin.collections.reduceRightIndexed */
fun ByteArray.reduceRightIndexed(operation: (index: Int, Byte, acc: Byte) -> Byte): Byte

/** Use `ByteArray.reduceRightIndexedOrNull(operation: (index: Int, Byte, acc: Byte) -> Byte)` to obtain `Byte?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun ByteArray.reduceRightIndexedOrNull(operation: (index: Int, Byte, acc: Byte) -> Byte): Byte?

/** Use `ByteArray.reduceRightOrNull(operation: (Byte, acc: Byte) -> Byte)` to obtain `Byte?`.
 * @see kotlin.collections.reduceRightOrNull */
fun ByteArray.reduceRightOrNull(operation: (Byte, acc: Byte) -> Byte): Byte?

/** Use `ByteArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun ByteArray.reverse(): Unit

/** Use `ByteArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun ByteArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `ByteArray.reversed()` to obtain `List<Byte>`.
 * @see kotlin.collections.reversed */
fun ByteArray.reversed(): List<Byte>

/** Use `ByteArray.reversedArray()` to obtain `ByteArray`.
 * @see kotlin.collections.reversedArray */
fun ByteArray.reversedArray(): ByteArray

/** Use `ByteArray.runningFold(initial: R, operation: (acc: R, Byte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> ByteArray.runningFold(initial: R, operation: (acc: R, Byte) -> R): List<R>

/** Use `ByteArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Byte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> ByteArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Byte) -> R): List<R>

/** Use `ByteArray.runningReduce(operation: (acc: Byte, Byte) -> Byte)` to obtain `List<Byte>`.
 * @see kotlin.collections.runningReduce */
fun ByteArray.runningReduce(operation: (acc: Byte, Byte) -> Byte): List<Byte>

/** Use `ByteArray.runningReduceIndexed(operation: (index: Int, acc: Byte, Byte) -> Byte)` to obtain `List<Byte>`.
 * @see kotlin.collections.runningReduceIndexed */
fun ByteArray.runningReduceIndexed(operation: (index: Int, acc: Byte, Byte) -> Byte): List<Byte>

/** Use `ByteArray.scan(initial: R, operation: (acc: R, Byte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> ByteArray.scan(initial: R, operation: (acc: R, Byte) -> R): List<R>

/** Use `ByteArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Byte) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> ByteArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Byte) -> R): List<R>

/** Use `ByteArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun ByteArray.shuffle(): Unit

/** Use `ByteArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun ByteArray.shuffle(random: Random): Unit

/** Use `ByteArray.single()` to obtain `Byte`.
 * @see kotlin.collections.single */
fun ByteArray.single(): Byte

/** Use `ByteArray.single(predicate: (Byte) -> Boolean)` to obtain `Byte`.
 * @see kotlin.collections.single */
fun ByteArray.single(predicate: (Byte) -> Boolean): Byte

/** Use `ByteArray.singleOrNull()` to obtain `Byte?`.
 * @see kotlin.collections.singleOrNull */
fun ByteArray.singleOrNull(): Byte?

/** Use `ByteArray.singleOrNull(predicate: (Byte) -> Boolean)` to obtain `Byte?`.
 * @see kotlin.collections.singleOrNull */
fun ByteArray.singleOrNull(predicate: (Byte) -> Boolean): Byte?

/** Use `ByteArray.slice(indices: IntRange)` to obtain `List<Byte>`.
 * @see kotlin.collections.slice */
fun ByteArray.slice(indices: IntRange): List<Byte>

/** Use `ByteArray.slice(indices: Iterable<Int>)` to obtain `List<Byte>`.
 * @see kotlin.collections.slice */
fun ByteArray.slice(indices: Iterable<Int>): List<Byte>

/** Use `ByteArray.sliceArray(indices: Collection<Int>)` to obtain `ByteArray`.
 * @see kotlin.collections.sliceArray */
fun ByteArray.sliceArray(indices: Collection<Int>): ByteArray

/** Use `ByteArray.sliceArray(indices: IntRange)` to obtain `ByteArray`.
 * @see kotlin.collections.sliceArray */
fun ByteArray.sliceArray(indices: IntRange): ByteArray

/** Use `ByteArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun ByteArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `ByteArray.sort()` for its side effects.
 * @see kotlin.collections.sort */
fun ByteArray.sort(): Unit

/** Use `ByteArray.sort(noinline comparison: (a: Byte, b: Byte) -> Int)` for its side effects.
 * @see kotlin.collections.sort */
fun ByteArray.sort(noinline comparison: (a: Byte, b: Byte) -> Int): Unit

/** Use `ByteArray.sortDescending()` for its side effects.
 * @see kotlin.collections.sortDescending */
fun ByteArray.sortDescending(): Unit

/** Use `ByteArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun ByteArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Use `ByteArray.sorted()` to obtain `List<Byte>`.
 * @see kotlin.collections.sorted */
fun ByteArray.sorted(): List<Byte>

/** Use `ByteArray.sortedArray()` to obtain `ByteArray`.
 * @see kotlin.collections.sortedArray */
fun ByteArray.sortedArray(): ByteArray

/** Use `ByteArray.sortedArrayDescending()` to obtain `ByteArray`.
 * @see kotlin.collections.sortedArrayDescending */
fun ByteArray.sortedArrayDescending(): ByteArray

/** Use `ByteArray.sortedBy(crossinline selector: (Byte) -> R?)` to obtain `List<Byte>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> ByteArray.sortedBy(crossinline selector: (Byte) -> R?): List<Byte>

/** Use `ByteArray.sortedByDescending(crossinline selector: (Byte) -> R?)` to obtain `List<Byte>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> ByteArray.sortedByDescending(crossinline selector: (Byte) -> R?): List<Byte>

/** Use `ByteArray.sortedDescending()` to obtain `List<Byte>`.
 * @see kotlin.collections.sortedDescending */
fun ByteArray.sortedDescending(): List<Byte>

/** Use `ByteArray.sortedWith(comparator: Comparator<in Byte>)` to obtain `List<Byte>`.
 * @see kotlin.collections.sortedWith */
fun ByteArray.sortedWith(comparator: Comparator<in Byte>): List<Byte>

/** Use `ByteArray.subtract(other: Iterable<Byte>)` to obtain `Set<Byte>`.
 * @see kotlin.collections.subtract */
fun ByteArray.subtract(other: Iterable<Byte>): Set<Byte>

/** Use `ByteArray.sum()` to obtain `Int`.
 * @see kotlin.collections.sum */
fun ByteArray.sum(): Int

/** Use `ByteArray.sumBy(selector: (Byte) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun ByteArray.sumBy(selector: (Byte) -> Int): Int

/** Use `ByteArray.sumByDouble(selector: (Byte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun ByteArray.sumByDouble(selector: (Byte) -> Double): Double

/** Use `ByteArray.sumOf(selector: (Byte) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> Double): Double

/** Use `ByteArray.sumOf(selector: (Byte) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> Int): Int

/** Use `ByteArray.sumOf(selector: (Byte) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> Long): Long

/** Use `ByteArray.sumOf(selector: (Byte) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> UInt): UInt

/** Use `ByteArray.sumOf(selector: (Byte) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> ULong): ULong

/** Use `ByteArray.sumOf(selector: (Byte) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> BigDecimal): BigDecimal

/** Use `ByteArray.sumOf(selector: (Byte) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun ByteArray.sumOf(selector: (Byte) -> BigInteger): BigInteger

/** Use `ByteArray.take(n: Int)` to obtain `List<Byte>`.
 * @see kotlin.collections.take */
fun ByteArray.take(n: Int): List<Byte>

/** Use `ByteArray.takeLast(n: Int)` to obtain `List<Byte>`.
 * @see kotlin.collections.takeLast */
fun ByteArray.takeLast(n: Int): List<Byte>

/** Use `ByteArray.takeLastWhile(predicate: (Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.takeLastWhile */
fun ByteArray.takeLastWhile(predicate: (Byte) -> Boolean): List<Byte>

/** Use `ByteArray.takeWhile(predicate: (Byte) -> Boolean)` to obtain `List<Byte>`.
 * @see kotlin.collections.takeWhile */
fun ByteArray.takeWhile(predicate: (Byte) -> Boolean): List<Byte>

/** Use `ByteArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Byte>> ByteArray.toCollection(destination: C): C

/** Use `ByteArray.toHashSet()` to obtain `HashSet<Byte>`.
 * @see kotlin.collections.toHashSet */
fun ByteArray.toHashSet(): HashSet<Byte>

/** Use `ByteArray.toList()` to obtain `List<Byte>`.
 * @see kotlin.collections.toList */
fun ByteArray.toList(): List<Byte>

/** Use `ByteArray.toMutableList()` to obtain `MutableList<Byte>`.
 * @see kotlin.collections.toMutableList */
fun ByteArray.toMutableList(): MutableList<Byte>

/** Use `ByteArray.toMutableSet()` to obtain `MutableSet<Byte>`.
 * @see kotlin.collections.toMutableSet */
fun ByteArray.toMutableSet(): MutableSet<Byte>

/** Use `ByteArray.toSet()` to obtain `Set<Byte>`.
 * @see kotlin.collections.toSet */
fun ByteArray.toSet(): Set<Byte>

/** Use `ByteArray.toSortedSet()` to obtain `SortedSet<Byte>`.
 * @see kotlin.collections.toSortedSet */
fun ByteArray.toSortedSet(): SortedSet<Byte>

/** Converts the contents of this byte array to a string using the specified charset.
 * @see kotlin.collections.toString */
fun ByteArray.toString(charset: Charset): String

/** Use `ByteArray.toTypedArray()` to obtain `Array<Byte>`.
 * @see kotlin.collections.toTypedArray */
fun ByteArray.toTypedArray(): Array<Byte>

/** Returns an array of type UByteArray, which is a copy of this array where each element is an unsigned reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toUByteArray */
fun ByteArray.toUByteArray(): UByteArray

/** Use `ByteArray.union(other: Iterable<Byte>)` to obtain `Set<Byte>`.
 * @see kotlin.collections.union */
fun ByteArray.union(other: Iterable<Byte>): Set<Byte>

/** Use `ByteArray.withIndex()` to obtain `Iterable<IndexedValue<Byte>>`.
 * @see kotlin.collections.withIndex */
fun ByteArray.withIndex(): Iterable<IndexedValue<Byte>>

/** Use `ByteArray.zip(other: Array<out R>)` to obtain `List<Pair<Byte, R>>`.
 * @see kotlin.collections.zip */
fun <R> ByteArray.zip(other: Array<out R>): List<Pair<Byte, R>>

/** Use `ByteArray.zip(other: ByteArray)` to obtain `List<Pair<Byte, Byte>>`.
 * @see kotlin.collections.zip */
fun ByteArray.zip(other: ByteArray): List<Pair<Byte, Byte>>

/** Use `ByteArray.zip(other: Array<out R>, transform: (a: Byte, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> ByteArray.zip(other: Array<out R>, transform: (a: Byte, b: R) -> V): List<V>

/** Use `ByteArray.zip(other: Iterable<R>)` to obtain `List<Pair<Byte, R>>`.
 * @see kotlin.collections.zip */
fun <R> ByteArray.zip(other: Iterable<R>): List<Pair<Byte, R>>

/** Use `ByteArray.zip(other: Iterable<R>, transform: (a: Byte, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> ByteArray.zip(other: Iterable<R>, transform: (a: Byte, b: R) -> V): List<V>

/** Use `ByteArray.zip(other: ByteArray, transform: (a: Byte, b: Byte) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> ByteArray.zip(other: ByteArray, transform: (a: Byte, b: Byte) -> V): List<V>
