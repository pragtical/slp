package kotlin.collections

/** Use `BooleanArray.all(predicate: (Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.all */
fun BooleanArray.all(predicate: (Boolean) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun BooleanArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> BooleanArray.allDistinctBy(selector: (Boolean) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun BooleanArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> BooleanArray.allEqualBy(selector: (Boolean) -> K): Boolean

/** Use `BooleanArray.any()` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun BooleanArray.any(): Boolean

/** Use `BooleanArray.any(predicate: (Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun BooleanArray.any(predicate: (Boolean) -> Boolean): Boolean

/** Use `BooleanArray.asIterable()` to obtain `Iterable<Boolean>`.
 * @see kotlin.collections.asIterable */
fun BooleanArray.asIterable(): Iterable<Boolean>

/** Use `BooleanArray.asList()` to obtain `List<Boolean>`.
 * @see kotlin.collections.asList */
fun BooleanArray.asList(): List<Boolean>

/** Use `BooleanArray.asSequence()` to obtain `Sequence<Boolean>`.
 * @see kotlin.collections.asSequence */
fun BooleanArray.asSequence(): Sequence<Boolean>

/** Use `BooleanArray.associate(transform: (Boolean) -> Pair<K, V>)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associate */
fun <K, V> BooleanArray.associate(transform: (Boolean) -> Pair<K, V>): Map<K, V>

/** Use `BooleanArray.associateBy(keySelector: (Boolean) -> K)` to obtain `Map<K, Boolean>`.
 * @see kotlin.collections.associateBy */
fun <K> BooleanArray.associateBy(keySelector: (Boolean) -> K): Map<K, Boolean>

/** Use `BooleanArray.associateBy(keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V)` to obtain `Map<K, V>`.
 * @see kotlin.collections.associateBy */
fun <K, V> BooleanArray.associateBy(keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V): Map<K, V>

/** Use `BooleanArray.associateByTo(destination: M, keySelector: (Boolean) -> K)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Boolean>> BooleanArray.associateByTo(destination: M, keySelector: (Boolean) -> K): M

/** Use `BooleanArray.associateByTo(destination: M, keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V)` to obtain `M`.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> BooleanArray.associateByTo(destination: M, keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V): M

/** Use `BooleanArray.associateTo(destination: M, transform: (Boolean) -> Pair<K, V>)` to obtain `M`.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> BooleanArray.associateTo(destination: M, transform: (Boolean) -> Pair<K, V>): M

/** Use `BooleanArray.associateWith(valueSelector: (Boolean) -> V)` to obtain `Map<Boolean, V>`.
 * @see kotlin.collections.associateWith */
fun <V> BooleanArray.associateWith(valueSelector: (Boolean) -> V): Map<Boolean, V>

/** Use `BooleanArray.associateWithTo(destination: M, valueSelector: (Boolean) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Boolean, in V>> BooleanArray.associateWithTo(destination: M, valueSelector: (Boolean) -> V): M

/** Use `BooleanArray.component1()` to obtain `Boolean`.
 * @see kotlin.collections.component1 */
fun BooleanArray.component1(): Boolean

/** Use `BooleanArray.component2()` to obtain `Boolean`.
 * @see kotlin.collections.component2 */
fun BooleanArray.component2(): Boolean

/** Use `BooleanArray.component3()` to obtain `Boolean`.
 * @see kotlin.collections.component3 */
fun BooleanArray.component3(): Boolean

/** Use `BooleanArray.component4()` to obtain `Boolean`.
 * @see kotlin.collections.component4 */
fun BooleanArray.component4(): Boolean

/** Use `BooleanArray.component5()` to obtain `Boolean`.
 * @see kotlin.collections.component5 */
fun BooleanArray.component5(): Boolean

/** Use `BooleanArray.contains(element: Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.contains */
fun BooleanArray.contains(element: Boolean): Boolean

/** Checks if the two specified arrays are structurally equal to one another.
 * @see kotlin.collections.contentEquals */
fun BooleanArray?.contentEquals(other: BooleanArray?): Boolean

/** Use `BooleanArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun BooleanArray?.contentHashCode(): Int

/** Use `BooleanArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun BooleanArray?.contentToString(): String

/** Use `BooleanArray.copyInto(destination: BooleanArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `BooleanArray`.
 * @see kotlin.collections.copyInto */
fun BooleanArray.copyInto(destination: BooleanArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): BooleanArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun BooleanArray.copyOf(newSize: Int, init: (Int) -> Boolean): BooleanArray

/** Use `BooleanArray.copyOf()` to obtain `BooleanArray`.
 * @see kotlin.collections.copyOf */
fun BooleanArray.copyOf(): BooleanArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with false values if necessary.
 * @see kotlin.collections.copyOf */
fun BooleanArray.copyOf(newSize: Int): BooleanArray

/** Use `BooleanArray.copyOfRange(fromIndex: Int, toIndex: Int)` to obtain `BooleanArray`.
 * @see kotlin.collections.copyOfRange */
fun BooleanArray.copyOfRange(fromIndex: Int, toIndex: Int): BooleanArray

/** Use `BooleanArray.count()` to obtain `Int`.
 * @see kotlin.collections.count */
fun BooleanArray.count(): Int

/** Use `BooleanArray.count(predicate: (Boolean) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun BooleanArray.count(predicate: (Boolean) -> Boolean): Int

/** Use `BooleanArray.distinct()` to obtain `List<Boolean>`.
 * @see kotlin.collections.distinct */
fun BooleanArray.distinct(): List<Boolean>

/** Use `BooleanArray.distinctBy(selector: (Boolean) -> K)` to obtain `List<Boolean>`.
 * @see kotlin.collections.distinctBy */
fun <K> BooleanArray.distinctBy(selector: (Boolean) -> K): List<Boolean>

/** Use `BooleanArray.drop(n: Int)` to obtain `List<Boolean>`.
 * @see kotlin.collections.drop */
fun BooleanArray.drop(n: Int): List<Boolean>

/** Use `BooleanArray.dropLast(n: Int)` to obtain `List<Boolean>`.
 * @see kotlin.collections.dropLast */
fun BooleanArray.dropLast(n: Int): List<Boolean>

/** Use `BooleanArray.dropLastWhile(predicate: (Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.dropLastWhile */
fun BooleanArray.dropLastWhile(predicate: (Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.dropWhile(predicate: (Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.dropWhile */
fun BooleanArray.dropWhile(predicate: (Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.elementAt(index: Int)` to obtain `Boolean`.
 * @see kotlin.collections.elementAt */
fun BooleanArray.elementAt(index: Int): Boolean

/** Use `BooleanArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.elementAtOrElse */
fun BooleanArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Boolean): Boolean

/** Use `BooleanArray.elementAtOrNull(index: Int)` to obtain `Boolean?`.
 * @see kotlin.collections.elementAtOrNull */
fun BooleanArray.elementAtOrNull(index: Int): Boolean?

/** Use `BooleanArray.fill(element: Boolean, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun BooleanArray.fill(element: Boolean, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `BooleanArray.filter(predicate: (Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.filter */
fun BooleanArray.filter(predicate: (Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.filterIndexed(predicate: (index: Int, Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.filterIndexed */
fun BooleanArray.filterIndexed(predicate: (index: Int, Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.filterIndexedTo(destination: C, predicate: (index: Int, Boolean) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Boolean>> BooleanArray.filterIndexedTo(destination: C, predicate: (index: Int, Boolean) -> Boolean): C

/** Use `BooleanArray.filterNot(predicate: (Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.filterNot */
fun BooleanArray.filterNot(predicate: (Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.filterNotTo(destination: C, predicate: (Boolean) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Boolean>> BooleanArray.filterNotTo(destination: C, predicate: (Boolean) -> Boolean): C

/** Use `BooleanArray.filterTo(destination: C, predicate: (Boolean) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Boolean>> BooleanArray.filterTo(destination: C, predicate: (Boolean) -> Boolean): C

/** Use `BooleanArray.find(predicate: (Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.find */
fun BooleanArray.find(predicate: (Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.findLast(predicate: (Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.findLast */
fun BooleanArray.findLast(predicate: (Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.first()` to obtain `Boolean`.
 * @see kotlin.collections.first */
fun BooleanArray.first(): Boolean

/** Use `BooleanArray.first(predicate: (Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.first */
fun BooleanArray.first(predicate: (Boolean) -> Boolean): Boolean

/** Use `BooleanArray.firstOrNull()` to obtain `Boolean?`.
 * @see kotlin.collections.firstOrNull */
fun BooleanArray.firstOrNull(): Boolean?

/** Use `BooleanArray.firstOrNull(predicate: (Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.firstOrNull */
fun BooleanArray.firstOrNull(predicate: (Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.flatMap(transform: (Boolean) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMap */
fun <R> BooleanArray.flatMap(transform: (Boolean) -> Iterable<R>): List<R>

/** Use `BooleanArray.flatMapIndexed(transform: (index: Int, Boolean) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> BooleanArray.flatMapIndexed(transform: (index: Int, Boolean) -> Iterable<R>): List<R>

/** Use `BooleanArray.flatMapIndexedTo(destination: C, transform: (index: Int, Boolean) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> BooleanArray.flatMapIndexedTo(destination: C, transform: (index: Int, Boolean) -> Iterable<R>): C

/** Use `BooleanArray.flatMapTo(destination: C, transform: (Boolean) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> BooleanArray.flatMapTo(destination: C, transform: (Boolean) -> Iterable<R>): C

/** Use `BooleanArray.fold(initial: R, operation: (acc: R, Boolean) -> R)` to obtain `R`.
 * @see kotlin.collections.fold */
fun <R> BooleanArray.fold(initial: R, operation: (acc: R, Boolean) -> R): R

/** Use `BooleanArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Boolean) -> R)` to obtain `R`.
 * @see kotlin.collections.foldIndexed */
fun <R> BooleanArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Boolean) -> R): R

/** Use `BooleanArray.foldRight(initial: R, operation: (Boolean, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRight */
fun <R> BooleanArray.foldRight(initial: R, operation: (Boolean, acc: R) -> R): R

/** Use `BooleanArray.foldRightIndexed(initial: R, operation: (index: Int, Boolean, acc: R) -> R)` to obtain `R`.
 * @see kotlin.collections.foldRightIndexed */
fun <R> BooleanArray.foldRightIndexed(initial: R, operation: (index: Int, Boolean, acc: R) -> R): R

/** Use `BooleanArray.forEach(action: (Boolean) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun BooleanArray.forEach(action: (Boolean) -> Unit): Unit

/** Use `BooleanArray.forEachIndexed(action: (index: Int, Boolean) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun BooleanArray.forEachIndexed(action: (index: Int, Boolean) -> Unit): Unit

/** Use `BooleanArray.getOrElse(index: Int, defaultValue: (Int) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.getOrElse */
fun BooleanArray.getOrElse(index: Int, defaultValue: (Int) -> Boolean): Boolean

/** Use `BooleanArray.getOrNull(index: Int)` to obtain `Boolean?`.
 * @see kotlin.collections.getOrNull */
fun BooleanArray.getOrNull(index: Int): Boolean?

/** Use `BooleanArray.groupBy(keySelector: (Boolean) -> K)` to obtain `Map<K, List<Boolean>>`.
 * @see kotlin.collections.groupBy */
fun <K> BooleanArray.groupBy(keySelector: (Boolean) -> K): Map<K, List<Boolean>>

/** Use `BooleanArray.groupBy(keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V)` to obtain `Map<K, List<V>>`.
 * @see kotlin.collections.groupBy */
fun <K, V> BooleanArray.groupBy(keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V): Map<K, List<V>>

/** Use `BooleanArray.groupByTo(destination: M, keySelector: (Boolean) -> K)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Boolean>>> BooleanArray.groupByTo(destination: M, keySelector: (Boolean) -> K): M

/** Use `BooleanArray.groupByTo(destination: M, keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V)` to obtain `M`.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> BooleanArray.groupByTo(destination: M, keySelector: (Boolean) -> K, valueTransform: (Boolean) -> V): M

/** Use `BooleanArray.indexOf(element: Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOf */
fun BooleanArray.indexOf(element: Boolean): Int

/** Use `BooleanArray.indexOfFirst(predicate: (Boolean) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfFirst */
fun BooleanArray.indexOfFirst(predicate: (Boolean) -> Boolean): Int

/** Use `BooleanArray.indexOfLast(predicate: (Boolean) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.indexOfLast */
fun BooleanArray.indexOfLast(predicate: (Boolean) -> Boolean): Int

/** Use `BooleanArray.indices` to obtain `IntRange`.
 * @see kotlin.collections.indices */
val BooleanArray.indices: IntRange

/** Use `BooleanArray.intersect(other: Iterable<Boolean>)` to obtain `Set<Boolean>`.
 * @see kotlin.collections.intersect */
fun BooleanArray.intersect(other: Iterable<Boolean>): Set<Boolean>

/** Use `BooleanArray.isEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isEmpty */
fun BooleanArray.isEmpty(): Boolean

/** Use `BooleanArray.isNotEmpty()` to obtain `Boolean`.
 * @see kotlin.collections.isNotEmpty */
fun BooleanArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun BooleanArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> BooleanArray.isSortedBy(selector: (Boolean) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> BooleanArray.isSortedByDescending(selector: (Boolean) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun BooleanArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun BooleanArray.isSortedWith(comparator: Comparator<in Boolean>): Boolean

/** Use `BooleanArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Boolean) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> BooleanArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Boolean) -> CharSequence? = null): A

/** Use `BooleanArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Boolean) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun BooleanArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Boolean) -> CharSequence? = null): String

/** Use `BooleanArray.last()` to obtain `Boolean`.
 * @see kotlin.collections.last */
fun BooleanArray.last(): Boolean

/** Use `BooleanArray.last(predicate: (Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.last */
fun BooleanArray.last(predicate: (Boolean) -> Boolean): Boolean

/** Use `BooleanArray.lastIndex` to obtain `Int`.
 * @see kotlin.collections.lastIndex */
val BooleanArray.lastIndex: Int

/** Use `BooleanArray.lastIndexOf(element: Boolean)` to obtain `Int`.
 * @see kotlin.collections.lastIndexOf */
fun BooleanArray.lastIndexOf(element: Boolean): Int

/** Use `BooleanArray.lastOrNull()` to obtain `Boolean?`.
 * @see kotlin.collections.lastOrNull */
fun BooleanArray.lastOrNull(): Boolean?

/** Use `BooleanArray.lastOrNull(predicate: (Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.lastOrNull */
fun BooleanArray.lastOrNull(predicate: (Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.map(transform: (Boolean) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.map */
fun <R> BooleanArray.map(transform: (Boolean) -> R): List<R>

/** Use `BooleanArray.mapIndexed(transform: (index: Int, Boolean) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.mapIndexed */
fun <R> BooleanArray.mapIndexed(transform: (index: Int, Boolean) -> R): List<R>

/** Use `BooleanArray.mapIndexedTo(destination: C, transform: (index: Int, Boolean) -> R)` to obtain `C`.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> BooleanArray.mapIndexedTo(destination: C, transform: (index: Int, Boolean) -> R): C

/** Use `BooleanArray.mapTo(destination: C, transform: (Boolean) -> R)` to obtain `C`.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> BooleanArray.mapTo(destination: C, transform: (Boolean) -> R): C

/** Use `BooleanArray.maxBy(selector: (Boolean) -> R)` to obtain `Boolean`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> BooleanArray.maxBy(selector: (Boolean) -> R): Boolean

/** Use `BooleanArray.maxBy(selector: (Boolean) -> R)` to obtain `Boolean?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> BooleanArray.maxBy(selector: (Boolean) -> R): Boolean?

/** Use `BooleanArray.maxByOrNull(selector: (Boolean) -> R)` to obtain `Boolean?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> BooleanArray.maxByOrNull(selector: (Boolean) -> R): Boolean?

/** Use `BooleanArray.maxOf(selector: (Boolean) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun BooleanArray.maxOf(selector: (Boolean) -> Double): Double

/** Use `BooleanArray.maxOf(selector: (Boolean) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun BooleanArray.maxOf(selector: (Boolean) -> Float): Float

/** Use `BooleanArray.maxOf(selector: (Boolean) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> BooleanArray.maxOf(selector: (Boolean) -> R): R

/** Use `BooleanArray.maxOfOrNull(selector: (Boolean) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun BooleanArray.maxOfOrNull(selector: (Boolean) -> Double): Double?

/** Use `BooleanArray.maxOfOrNull(selector: (Boolean) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun BooleanArray.maxOfOrNull(selector: (Boolean) -> Float): Float?

/** Use `BooleanArray.maxOfOrNull(selector: (Boolean) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> BooleanArray.maxOfOrNull(selector: (Boolean) -> R): R?

/** Use `BooleanArray.maxOfWith(comparator: Comparator<in R>, selector: (Boolean) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> BooleanArray.maxOfWith(comparator: Comparator<in R>, selector: (Boolean) -> R): R

/** Use `BooleanArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Boolean) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> BooleanArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Boolean) -> R): R?

/** Use `BooleanArray.maxWith(comparator: Comparator<in Boolean>)` to obtain `Boolean`.
 * @see kotlin.collections.maxWith */
fun BooleanArray.maxWith(comparator: Comparator<in Boolean>): Boolean

/** Use `BooleanArray.maxWith(comparator: Comparator<in Boolean>)` to obtain `Boolean?`.
 * @see kotlin.collections.maxWith */
fun BooleanArray.maxWith(comparator: Comparator<in Boolean>): Boolean?

/** Use `BooleanArray.maxWithOrNull(comparator: Comparator<in Boolean>)` to obtain `Boolean?`.
 * @see kotlin.collections.maxWithOrNull */
fun BooleanArray.maxWithOrNull(comparator: Comparator<in Boolean>): Boolean?

/** Use `BooleanArray.minBy(selector: (Boolean) -> R)` to obtain `Boolean`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> BooleanArray.minBy(selector: (Boolean) -> R): Boolean

/** Use `BooleanArray.minBy(selector: (Boolean) -> R)` to obtain `Boolean?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> BooleanArray.minBy(selector: (Boolean) -> R): Boolean?

/** Use `BooleanArray.minByOrNull(selector: (Boolean) -> R)` to obtain `Boolean?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> BooleanArray.minByOrNull(selector: (Boolean) -> R): Boolean?

/** Use `BooleanArray.minOf(selector: (Boolean) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun BooleanArray.minOf(selector: (Boolean) -> Double): Double

/** Use `BooleanArray.minOf(selector: (Boolean) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun BooleanArray.minOf(selector: (Boolean) -> Float): Float

/** Use `BooleanArray.minOf(selector: (Boolean) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> BooleanArray.minOf(selector: (Boolean) -> R): R

/** Use `BooleanArray.minOfOrNull(selector: (Boolean) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun BooleanArray.minOfOrNull(selector: (Boolean) -> Double): Double?

/** Use `BooleanArray.minOfOrNull(selector: (Boolean) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun BooleanArray.minOfOrNull(selector: (Boolean) -> Float): Float?

/** Use `BooleanArray.minOfOrNull(selector: (Boolean) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> BooleanArray.minOfOrNull(selector: (Boolean) -> R): R?

/** Use `BooleanArray.minOfWith(comparator: Comparator<in R>, selector: (Boolean) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> BooleanArray.minOfWith(comparator: Comparator<in R>, selector: (Boolean) -> R): R

/** Use `BooleanArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Boolean) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> BooleanArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Boolean) -> R): R?

/** Use `BooleanArray.minWith(comparator: Comparator<in Boolean>)` to obtain `Boolean`.
 * @see kotlin.collections.minWith */
fun BooleanArray.minWith(comparator: Comparator<in Boolean>): Boolean

/** Use `BooleanArray.minWith(comparator: Comparator<in Boolean>)` to obtain `Boolean?`.
 * @see kotlin.collections.minWith */
fun BooleanArray.minWith(comparator: Comparator<in Boolean>): Boolean?

/** Use `BooleanArray.minWithOrNull(comparator: Comparator<in Boolean>)` to obtain `Boolean?`.
 * @see kotlin.collections.minWithOrNull */
fun BooleanArray.minWithOrNull(comparator: Comparator<in Boolean>): Boolean?

/** Use `BooleanArray.none()` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun BooleanArray.none(): Boolean

/** Use `BooleanArray.none(predicate: (Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun BooleanArray.none(predicate: (Boolean) -> Boolean): Boolean

/** Use `BooleanArray.onEach(action: (Boolean) -> Unit)` to obtain `BooleanArray`.
 * @see kotlin.collections.onEach */
fun BooleanArray.onEach(action: (Boolean) -> Unit): BooleanArray

/** Use `BooleanArray.onEachIndexed(action: (index: Int, Boolean) -> Unit)` to obtain `BooleanArray`.
 * @see kotlin.collections.onEachIndexed */
fun BooleanArray.onEachIndexed(action: (index: Int, Boolean) -> Unit): BooleanArray

/** Use `BooleanArray.partition(predicate: (Boolean) -> Boolean)` to obtain `Pair<List<Boolean>, List<Boolean>>`.
 * @see kotlin.collections.partition */
fun BooleanArray.partition(predicate: (Boolean) -> Boolean): Pair<List<Boolean>, List<Boolean>>

/** Use `BooleanArray.plus(element: Boolean)` to obtain `BooleanArray`.
 * @see kotlin.collections.plus */
fun BooleanArray.plus(element: Boolean): BooleanArray

/** Use `BooleanArray.plus(elements: Collection<Boolean>)` to obtain `BooleanArray`.
 * @see kotlin.collections.plus */
fun BooleanArray.plus(elements: Collection<Boolean>): BooleanArray

/** Use `BooleanArray.plus(elements: BooleanArray)` to obtain `BooleanArray`.
 * @see kotlin.collections.plus */
fun BooleanArray.plus(elements: BooleanArray): BooleanArray

/** Use `BooleanArray.random()` to obtain `Boolean`.
 * @see kotlin.collections.random */
fun BooleanArray.random(): Boolean

/** Use `BooleanArray.random(random: Random)` to obtain `Boolean`.
 * @see kotlin.collections.random */
fun BooleanArray.random(random: Random): Boolean

/** Use `BooleanArray.randomOrNull()` to obtain `Boolean?`.
 * @see kotlin.collections.randomOrNull */
fun BooleanArray.randomOrNull(): Boolean?

/** Use `BooleanArray.randomOrNull(random: Random)` to obtain `Boolean?`.
 * @see kotlin.collections.randomOrNull */
fun BooleanArray.randomOrNull(random: Random): Boolean?

/** Use `BooleanArray.reduce(operation: (acc: Boolean, Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.reduce */
fun BooleanArray.reduce(operation: (acc: Boolean, Boolean) -> Boolean): Boolean

/** Use `BooleanArray.reduceIndexed(operation: (index: Int, acc: Boolean, Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.reduceIndexed */
fun BooleanArray.reduceIndexed(operation: (index: Int, acc: Boolean, Boolean) -> Boolean): Boolean

/** Use `BooleanArray.reduceIndexedOrNull(operation: (index: Int, acc: Boolean, Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun BooleanArray.reduceIndexedOrNull(operation: (index: Int, acc: Boolean, Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.reduceOrNull(operation: (acc: Boolean, Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.reduceOrNull */
fun BooleanArray.reduceOrNull(operation: (acc: Boolean, Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.reduceRight(operation: (Boolean, acc: Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.reduceRight */
fun BooleanArray.reduceRight(operation: (Boolean, acc: Boolean) -> Boolean): Boolean

/** Use `BooleanArray.reduceRightIndexed(operation: (index: Int, Boolean, acc: Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.reduceRightIndexed */
fun BooleanArray.reduceRightIndexed(operation: (index: Int, Boolean, acc: Boolean) -> Boolean): Boolean

/** Use `BooleanArray.reduceRightIndexedOrNull(operation: (index: Int, Boolean, acc: Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun BooleanArray.reduceRightIndexedOrNull(operation: (index: Int, Boolean, acc: Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.reduceRightOrNull(operation: (Boolean, acc: Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.reduceRightOrNull */
fun BooleanArray.reduceRightOrNull(operation: (Boolean, acc: Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.reverse()` for its side effects.
 * @see kotlin.collections.reverse */
fun BooleanArray.reverse(): Unit

/** Use `BooleanArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun BooleanArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Use `BooleanArray.reversed()` to obtain `List<Boolean>`.
 * @see kotlin.collections.reversed */
fun BooleanArray.reversed(): List<Boolean>

/** Use `BooleanArray.reversedArray()` to obtain `BooleanArray`.
 * @see kotlin.collections.reversedArray */
fun BooleanArray.reversedArray(): BooleanArray

/** Use `BooleanArray.runningFold(initial: R, operation: (acc: R, Boolean) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> BooleanArray.runningFold(initial: R, operation: (acc: R, Boolean) -> R): List<R>

/** Use `BooleanArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Boolean) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> BooleanArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Boolean) -> R): List<R>

/** Use `BooleanArray.runningReduce(operation: (acc: Boolean, Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.runningReduce */
fun BooleanArray.runningReduce(operation: (acc: Boolean, Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.runningReduceIndexed(operation: (index: Int, acc: Boolean, Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.runningReduceIndexed */
fun BooleanArray.runningReduceIndexed(operation: (index: Int, acc: Boolean, Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.scan(initial: R, operation: (acc: R, Boolean) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> BooleanArray.scan(initial: R, operation: (acc: R, Boolean) -> R): List<R>

/** Use `BooleanArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Boolean) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> BooleanArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Boolean) -> R): List<R>

/** Use `BooleanArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun BooleanArray.shuffle(): Unit

/** Use `BooleanArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun BooleanArray.shuffle(random: Random): Unit

/** Use `BooleanArray.single()` to obtain `Boolean`.
 * @see kotlin.collections.single */
fun BooleanArray.single(): Boolean

/** Use `BooleanArray.single(predicate: (Boolean) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.single */
fun BooleanArray.single(predicate: (Boolean) -> Boolean): Boolean

/** Use `BooleanArray.singleOrNull()` to obtain `Boolean?`.
 * @see kotlin.collections.singleOrNull */
fun BooleanArray.singleOrNull(): Boolean?

/** Use `BooleanArray.singleOrNull(predicate: (Boolean) -> Boolean)` to obtain `Boolean?`.
 * @see kotlin.collections.singleOrNull */
fun BooleanArray.singleOrNull(predicate: (Boolean) -> Boolean): Boolean?

/** Use `BooleanArray.slice(indices: IntRange)` to obtain `List<Boolean>`.
 * @see kotlin.collections.slice */
fun BooleanArray.slice(indices: IntRange): List<Boolean>

/** Use `BooleanArray.slice(indices: Iterable<Int>)` to obtain `List<Boolean>`.
 * @see kotlin.collections.slice */
fun BooleanArray.slice(indices: Iterable<Int>): List<Boolean>

/** Use `BooleanArray.sliceArray(indices: Collection<Int>)` to obtain `BooleanArray`.
 * @see kotlin.collections.sliceArray */
fun BooleanArray.sliceArray(indices: Collection<Int>): BooleanArray

/** Use `BooleanArray.sliceArray(indices: IntRange)` to obtain `BooleanArray`.
 * @see kotlin.collections.sliceArray */
fun BooleanArray.sliceArray(indices: IntRange): BooleanArray

/** Use `BooleanArray.sortedBy(crossinline selector: (Boolean) -> R?)` to obtain `List<Boolean>`.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> BooleanArray.sortedBy(crossinline selector: (Boolean) -> R?): List<Boolean>

/** Use `BooleanArray.sortedByDescending(crossinline selector: (Boolean) -> R?)` to obtain `List<Boolean>`.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> BooleanArray.sortedByDescending(crossinline selector: (Boolean) -> R?): List<Boolean>

/** Use `BooleanArray.sortedWith(comparator: Comparator<in Boolean>)` to obtain `List<Boolean>`.
 * @see kotlin.collections.sortedWith */
fun BooleanArray.sortedWith(comparator: Comparator<in Boolean>): List<Boolean>

/** Use `BooleanArray.subtract(other: Iterable<Boolean>)` to obtain `Set<Boolean>`.
 * @see kotlin.collections.subtract */
fun BooleanArray.subtract(other: Iterable<Boolean>): Set<Boolean>

/** Use `BooleanArray.sumBy(selector: (Boolean) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumBy */
fun BooleanArray.sumBy(selector: (Boolean) -> Int): Int

/** Use `BooleanArray.sumByDouble(selector: (Boolean) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumByDouble */
fun BooleanArray.sumByDouble(selector: (Boolean) -> Double): Double

/** Use `BooleanArray.sumOf(selector: (Boolean) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> Double): Double

/** Use `BooleanArray.sumOf(selector: (Boolean) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> Int): Int

/** Use `BooleanArray.sumOf(selector: (Boolean) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> Long): Long

/** Use `BooleanArray.sumOf(selector: (Boolean) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> UInt): UInt

/** Use `BooleanArray.sumOf(selector: (Boolean) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> ULong): ULong

/** Use `BooleanArray.sumOf(selector: (Boolean) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> BigDecimal): BigDecimal

/** Use `BooleanArray.sumOf(selector: (Boolean) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun BooleanArray.sumOf(selector: (Boolean) -> BigInteger): BigInteger

/** Use `BooleanArray.take(n: Int)` to obtain `List<Boolean>`.
 * @see kotlin.collections.take */
fun BooleanArray.take(n: Int): List<Boolean>

/** Use `BooleanArray.takeLast(n: Int)` to obtain `List<Boolean>`.
 * @see kotlin.collections.takeLast */
fun BooleanArray.takeLast(n: Int): List<Boolean>

/** Use `BooleanArray.takeLastWhile(predicate: (Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.takeLastWhile */
fun BooleanArray.takeLastWhile(predicate: (Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.takeWhile(predicate: (Boolean) -> Boolean)` to obtain `List<Boolean>`.
 * @see kotlin.collections.takeWhile */
fun BooleanArray.takeWhile(predicate: (Boolean) -> Boolean): List<Boolean>

/** Use `BooleanArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Boolean>> BooleanArray.toCollection(destination: C): C

/** Use `BooleanArray.toHashSet()` to obtain `HashSet<Boolean>`.
 * @see kotlin.collections.toHashSet */
fun BooleanArray.toHashSet(): HashSet<Boolean>

/** Use `BooleanArray.toList()` to obtain `List<Boolean>`.
 * @see kotlin.collections.toList */
fun BooleanArray.toList(): List<Boolean>

/** Use `BooleanArray.toMutableList()` to obtain `MutableList<Boolean>`.
 * @see kotlin.collections.toMutableList */
fun BooleanArray.toMutableList(): MutableList<Boolean>

/** Use `BooleanArray.toMutableSet()` to obtain `MutableSet<Boolean>`.
 * @see kotlin.collections.toMutableSet */
fun BooleanArray.toMutableSet(): MutableSet<Boolean>

/** Use `BooleanArray.toSet()` to obtain `Set<Boolean>`.
 * @see kotlin.collections.toSet */
fun BooleanArray.toSet(): Set<Boolean>

/** Use `BooleanArray.toSortedSet()` to obtain `SortedSet<Boolean>`.
 * @see kotlin.collections.toSortedSet */
fun BooleanArray.toSortedSet(): SortedSet<Boolean>

/** Use `BooleanArray.toTypedArray()` to obtain `Array<Boolean>`.
 * @see kotlin.collections.toTypedArray */
fun BooleanArray.toTypedArray(): Array<Boolean>

/** Use `BooleanArray.union(other: Iterable<Boolean>)` to obtain `Set<Boolean>`.
 * @see kotlin.collections.union */
fun BooleanArray.union(other: Iterable<Boolean>): Set<Boolean>

/** Use `BooleanArray.withIndex()` to obtain `Iterable<IndexedValue<Boolean>>`.
 * @see kotlin.collections.withIndex */
fun BooleanArray.withIndex(): Iterable<IndexedValue<Boolean>>

/** Use `BooleanArray.zip(other: Array<out R>)` to obtain `List<Pair<Boolean, R>>`.
 * @see kotlin.collections.zip */
fun <R> BooleanArray.zip(other: Array<out R>): List<Pair<Boolean, R>>

/** Use `BooleanArray.zip(other: BooleanArray)` to obtain `List<Pair<Boolean, Boolean>>`.
 * @see kotlin.collections.zip */
fun BooleanArray.zip(other: BooleanArray): List<Pair<Boolean, Boolean>>

/** Use `BooleanArray.zip(other: Array<out R>, transform: (a: Boolean, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> BooleanArray.zip(other: Array<out R>, transform: (a: Boolean, b: R) -> V): List<V>

/** Use `BooleanArray.zip(other: Iterable<R>)` to obtain `List<Pair<Boolean, R>>`.
 * @see kotlin.collections.zip */
fun <R> BooleanArray.zip(other: Iterable<R>): List<Pair<Boolean, R>>

/** Use `BooleanArray.zip(other: Iterable<R>, transform: (a: Boolean, b: R) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <R, V> BooleanArray.zip(other: Iterable<R>, transform: (a: Boolean, b: R) -> V): List<V>

/** Use `BooleanArray.zip(other: BooleanArray, transform: (a: Boolean, b: Boolean) -> V)` to obtain `List<V>`.
 * @see kotlin.collections.zip */
fun <V> BooleanArray.zip(other: BooleanArray, transform: (a: Boolean, b: Boolean) -> V): List<V>
