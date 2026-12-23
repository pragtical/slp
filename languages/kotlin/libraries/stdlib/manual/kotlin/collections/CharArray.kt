package kotlin.collections

/** Returns true if all elements match the given predicate.
 * @see kotlin.collections.all */
fun CharArray.all(predicate: (Char) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun CharArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> CharArray.allDistinctBy(selector: (Char) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun CharArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> CharArray.allEqualBy(selector: (Char) -> K): Boolean

/** Returns true if array has at least one element.
 * @see kotlin.collections.any */
fun CharArray.any(): Boolean

/** Use `CharArray.any(predicate: (Char) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.any */
fun CharArray.any(predicate: (Char) -> Boolean): Boolean

/** Creates an Iterable instance that wraps the original array returning its elements when being iterated.
 * @see kotlin.collections.asIterable */
fun CharArray.asIterable(): Iterable<Char>

/** Returns a List that wraps the original array.
 * @see kotlin.collections.asList */
fun CharArray.asList(): List<Char>

/** Creates a Sequence instance that wraps the original array returning its elements when being iterated.
 * @see kotlin.collections.asSequence */
fun CharArray.asSequence(): Sequence<Char>

/** Returns a Map containing key-value pairs provided by transform function applied to elements of the given array.
 * @see kotlin.collections.associate */
fun <K, V> CharArray.associate(transform: (Char) -> Pair<K, V>): Map<K, V>

/** Returns a Map containing the elements from the given array indexed by the key returned from keySelector function applied to each element.
 * @see kotlin.collections.associateBy */
fun <K> CharArray.associateBy(keySelector: (Char) -> K): Map<K, Char>

/** Returns a Map containing the values provided by valueTransform and indexed by keySelector functions applied to elements of the given array.
 * @see kotlin.collections.associateBy */
fun <K, V> CharArray.associateBy(keySelector: (Char) -> K, valueTransform: (Char) -> V): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function applied to each element of the given array and value is the element itself.
 * @see kotlin.collections.associateByTo */
fun <K, M : MutableMap<in K, in Char>> CharArray.associateByTo(destination: M, keySelector: (Char) -> K): M

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function and and value is provided by the valueTransform function applied to elements of the given array.
 * @see kotlin.collections.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> CharArray.associateByTo(destination: M, keySelector: (Char) -> K, valueTransform: (Char) -> V): M

/** Populates and returns the destination mutable map with key-value pairs provided by transform function applied to each element of the given array.
 * @see kotlin.collections.associateTo */
fun <K, V, M : MutableMap<in K, in V>> CharArray.associateTo(destination: M, transform: (Char) -> Pair<K, V>): M

/** Use `CharArray.associateWith(valueSelector: (Char) -> V)` to obtain `Map<Char, V>`.
 * @see kotlin.collections.associateWith */
fun <V> CharArray.associateWith(valueSelector: (Char) -> V): Map<Char, V>

/** Use `CharArray.associateWithTo(destination: M, valueSelector: (Char) -> V)` to obtain `M`.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in Char, in V>> CharArray.associateWithTo(destination: M, valueSelector: (Char) -> V): M

/** Searches the array or the range of the array for the provided element using the binary search algorithm. The array is expected to be sorted, otherwise the result is undefined.
 * @see kotlin.collections.binarySearch */
fun CharArray.binarySearch(element: Char, fromIndex: Int = 0, toIndex: Int = size): Int

/** Returns 1st element from the array.
 * @see kotlin.collections.component1 */
fun CharArray.component1(): Char

/** Returns 2nd element from the array.
 * @see kotlin.collections.component2 */
fun CharArray.component2(): Char

/** Returns 3rd element from the array.
 * @see kotlin.collections.component3 */
fun CharArray.component3(): Char

/** Returns 4th element from the array.
 * @see kotlin.collections.component4 */
fun CharArray.component4(): Char

/** Returns 5th element from the array.
 * @see kotlin.collections.component5 */
fun CharArray.component5(): Char

/** Returns true if element is found in the array.
 * @see kotlin.collections.contains */
fun CharArray.contains(element: Char): Boolean

/** Checks if the two specified arrays are structurally equal to one another.
 * @see kotlin.collections.contentEquals */
fun CharArray?.contentEquals(other: CharArray?): Boolean

/** Returns a hash code based on the contents of this array as if it is List.
 * @see kotlin.collections.contentHashCode */
fun CharArray?.contentHashCode(): Int

/** Returns a string representation of the contents of the specified array as if it is List.
 * @see kotlin.collections.contentToString */
fun CharArray?.contentToString(): String

/** Copies this array or its subrange into the destination array and returns that array.
 * @see kotlin.collections.copyInto */
fun CharArray.copyInto(destination: CharArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): CharArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun CharArray.copyOf(newSize: Int, init: (Int) -> Char): CharArray

/** Returns new array which is a copy of the original array.
 * @see kotlin.collections.copyOf */
fun CharArray.copyOf(): CharArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with null char (\u0000) values if necessary.
 * @see kotlin.collections.copyOf */
fun CharArray.copyOf(newSize: Int): CharArray

/** Returns a new array which is a copy of the specified range of the original array.
 * @see kotlin.collections.copyOfRange */
fun CharArray.copyOfRange(fromIndex: Int, toIndex: Int): CharArray

/** Returns the number of elements in this array.
 * @see kotlin.collections.count */
fun CharArray.count(): Int

/** Use `CharArray.count(predicate: (Char) -> Boolean)` to obtain `Int`.
 * @see kotlin.collections.count */
fun CharArray.count(predicate: (Char) -> Boolean): Int

/** Returns a list containing only distinct elements from the given array.
 * @see kotlin.collections.distinct */
fun CharArray.distinct(): List<Char>

/** Returns a list containing only elements from the given array having distinct keys returned by the given selector function.
 * @see kotlin.collections.distinctBy */
fun <K> CharArray.distinctBy(selector: (Char) -> K): List<Char>

/** Use `CharArray.drop(n: Int)` to obtain `List<Char>`.
 * @see kotlin.collections.drop */
fun CharArray.drop(n: Int): List<Char>

/** Use `CharArray.dropLast(n: Int)` to obtain `List<Char>`.
 * @see kotlin.collections.dropLast */
fun CharArray.dropLast(n: Int): List<Char>

/** Use `CharArray.dropLastWhile(predicate: (Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.dropLastWhile */
fun CharArray.dropLastWhile(predicate: (Char) -> Boolean): List<Char>

/** Use `CharArray.dropWhile(predicate: (Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.dropWhile */
fun CharArray.dropWhile(predicate: (Char) -> Boolean): List<Char>

/** Returns an element at the given index or throws an IndexOutOfBoundsException if the index is out of bounds of this array.
 * @see kotlin.collections.elementAt */
fun CharArray.elementAt(index: Int): Char

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this array.
 * @see kotlin.collections.elementAtOrElse */
fun CharArray.elementAtOrElse(index: Int, defaultValue: (Int) -> Char): Char

/** Returns an element at the given index or null if the index is out of bounds of this array.
 * @see kotlin.collections.elementAtOrNull */
fun CharArray.elementAtOrNull(index: Int): Char?

/** Fills this array or its subrange with the specified element value.
 * @see kotlin.collections.fill */
fun CharArray.fill(element: Char, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Use `CharArray.filter(predicate: (Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.filter */
fun CharArray.filter(predicate: (Char) -> Boolean): List<Char>

/** Use `CharArray.filterIndexed(predicate: (index: Int, Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.filterIndexed */
fun CharArray.filterIndexed(predicate: (index: Int, Char) -> Boolean): List<Char>

/** Use `CharArray.filterIndexedTo(destination: C, predicate: (index: Int, Char) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in Char>> CharArray.filterIndexedTo(destination: C, predicate: (index: Int, Char) -> Boolean): C

/** Use `CharArray.filterNot(predicate: (Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.filterNot */
fun CharArray.filterNot(predicate: (Char) -> Boolean): List<Char>

/** Use `CharArray.filterNotTo(destination: C, predicate: (Char) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in Char>> CharArray.filterNotTo(destination: C, predicate: (Char) -> Boolean): C

/** Use `CharArray.filterTo(destination: C, predicate: (Char) -> Boolean)` to obtain `C`.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in Char>> CharArray.filterTo(destination: C, predicate: (Char) -> Boolean): C

/** Use `CharArray.find(predicate: (Char) -> Boolean)` to obtain `Char?`.
 * @see kotlin.collections.find */
fun CharArray.find(predicate: (Char) -> Boolean): Char?

/** Use `CharArray.findLast(predicate: (Char) -> Boolean)` to obtain `Char?`.
 * @see kotlin.collections.findLast */
fun CharArray.findLast(predicate: (Char) -> Boolean): Char?

/** Returns the first element.
 * @see kotlin.collections.first */
fun CharArray.first(): Char

/** Use `CharArray.first(predicate: (Char) -> Boolean)` to obtain `Char`.
 * @see kotlin.collections.first */
fun CharArray.first(predicate: (Char) -> Boolean): Char

/** Returns the first element, or null if the array is empty.
 * @see kotlin.collections.firstOrNull */
fun CharArray.firstOrNull(): Char?

/** Use `CharArray.firstOrNull(predicate: (Char) -> Boolean)` to obtain `Char?`.
 * @see kotlin.collections.firstOrNull */
fun CharArray.firstOrNull(predicate: (Char) -> Boolean): Char?

/** Returns a single list of all elements yielded from results of transform function being invoked on each element of original array.
 * @see kotlin.collections.flatMap */
fun <R> CharArray.flatMap(transform: (Char) -> Iterable<R>): List<R>

/** Use `CharArray.flatMapIndexed(transform: (index: Int, Char) -> Iterable<R>)` to obtain `List<R>`.
 * @see kotlin.collections.flatMapIndexed */
fun <R> CharArray.flatMapIndexed(transform: (index: Int, Char) -> Iterable<R>): List<R>

/** Use `CharArray.flatMapIndexedTo(destination: C, transform: (index: Int, Char) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> CharArray.flatMapIndexedTo(destination: C, transform: (index: Int, Char) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original array, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> CharArray.flatMapTo(destination: C, transform: (Char) -> Iterable<R>): C

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.fold */
fun <R> CharArray.fold(initial: R, operation: (acc: R, Char) -> R): R

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element with its index in the original array.
 * @see kotlin.collections.foldIndexed */
fun <R> CharArray.foldIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.foldRight */
fun <R> CharArray.foldRight(initial: R, operation: (Char, acc: R) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each element with its index in the original array and current accumulator value.
 * @see kotlin.collections.foldRightIndexed */
fun <R> CharArray.foldRightIndexed(initial: R, operation: (index: Int, Char, acc: R) -> R): R

/** Use `CharArray.forEach(action: (Char) -> Unit)` for its side effects.
 * @see kotlin.collections.forEach */
fun CharArray.forEach(action: (Char) -> Unit): Unit

/** Use `CharArray.forEachIndexed(action: (index: Int, Char) -> Unit)` for its side effects.
 * @see kotlin.collections.forEachIndexed */
fun CharArray.forEachIndexed(action: (index: Int, Char) -> Unit): Unit

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this array.
 * @see kotlin.collections.getOrElse */
fun CharArray.getOrElse(index: Int, defaultValue: (Int) -> Char): Char

/** Returns an element at the given index or null if the index is out of bounds of this array.
 * @see kotlin.collections.getOrNull */
fun CharArray.getOrNull(index: Int): Char?

/** Groups elements of the original array by the key returned by the given keySelector function applied to each element and returns a map where each group key is associated with a list of corresponding elements.
 * @see kotlin.collections.groupBy */
fun <K> CharArray.groupBy(keySelector: (Char) -> K): Map<K, List<Char>>

/** Groups values returned by the valueTransform function applied to each element of the original array by the key returned by the given keySelector function applied to the element and returns a map where each group key is associated with a list of corresponding values.
 * @see kotlin.collections.groupBy */
fun <K, V> CharArray.groupBy(keySelector: (Char) -> K, valueTransform: (Char) -> V): Map<K, List<V>>

/** Groups elements of the original array by the key returned by the given keySelector function applied to each element and puts to the destination map each group key associated with a list of corresponding elements.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Char>>> CharArray.groupByTo(destination: M, keySelector: (Char) -> K): M

/** Groups values returned by the valueTransform function applied to each element of the original array by the key returned by the given keySelector function applied to the element and puts to the destination map each group key associated with a list of corresponding values.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> CharArray.groupByTo(destination: M, keySelector: (Char) -> K, valueTransform: (Char) -> V): M

/** Returns first index of element, or -1 if the array does not contain element.
 * @see kotlin.collections.indexOf */
fun CharArray.indexOf(element: Char): Int

/** Returns index of the first element matching the given predicate, or -1 if the array does not contain such element.
 * @see kotlin.collections.indexOfFirst */
fun CharArray.indexOfFirst(predicate: (Char) -> Boolean): Int

/** Returns index of the last element matching the given predicate, or -1 if the array does not contain such element.
 * @see kotlin.collections.indexOfLast */
fun CharArray.indexOfLast(predicate: (Char) -> Boolean): Int

/** Returns the range of valid indices for the array.
 * @see kotlin.collections.indices */
val CharArray.indices: IntRange

/** Returns a set containing elements of this array that are also contained in the specified other array.
 * @see kotlin.collections.intersect */
fun CharArray.intersect(other: Iterable<Char>): Set<Char>

/** Returns true if the array is empty.
 * @see kotlin.collections.isEmpty */
fun CharArray.isEmpty(): Boolean

/** Returns true if the array is not empty.
 * @see kotlin.collections.isNotEmpty */
fun CharArray.isNotEmpty(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun CharArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> CharArray.isSortedBy(selector: (Char) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> CharArray.isSortedByDescending(selector: (Char) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun CharArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun CharArray.isSortedWith(comparator: Comparator<in Char>): Boolean

/** Use `CharArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Char) -> CharSequence? = null)` to obtain `A`.
 * @see kotlin.collections.joinTo */
fun <A : Appendable> CharArray.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Char) -> CharSequence? = null): A

/** Use `CharArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Char) -> CharSequence? = null)` to obtain `String`.
 * @see kotlin.collections.joinToString */
fun CharArray.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (Char) -> CharSequence? = null): String

/** Returns the last element.
 * @see kotlin.collections.last */
fun CharArray.last(): Char

/** Use `CharArray.last(predicate: (Char) -> Boolean)` to obtain `Char`.
 * @see kotlin.collections.last */
fun CharArray.last(predicate: (Char) -> Boolean): Char

/** Returns the last valid index for the array.
 * @see kotlin.collections.lastIndex */
val CharArray.lastIndex: Int

/** Returns last index of element, or -1 if the array does not contain element.
 * @see kotlin.collections.lastIndexOf */
fun CharArray.lastIndexOf(element: Char): Int

/** Returns the last element, or null if the array is empty.
 * @see kotlin.collections.lastOrNull */
fun CharArray.lastOrNull(): Char?

/** Use `CharArray.lastOrNull(predicate: (Char) -> Boolean)` to obtain `Char?`.
 * @see kotlin.collections.lastOrNull */
fun CharArray.lastOrNull(predicate: (Char) -> Boolean): Char?

/** Returns a list containing the results of applying the given transform function to each element in the original array.
 * @see kotlin.collections.map */
fun <R> CharArray.map(transform: (Char) -> R): List<R>

/** Returns a list containing the results of applying the given transform function to each element and its index in the original array.
 * @see kotlin.collections.mapIndexed */
fun <R> CharArray.mapIndexed(transform: (index: Int, Char) -> R): List<R>

/** Applies the given transform function to each element and its index in the original array and appends the results to the given destination.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> CharArray.mapIndexedTo(destination: C, transform: (index: Int, Char) -> R): C

/** Applies the given transform function to each element of the original array and appends the results to the given destination.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> CharArray.mapTo(destination: C, transform: (Char) -> R): C

/** Use `CharArray.max()` to obtain `Char`.
 * @see kotlin.collections.max */
fun CharArray.max(): Char

/** Use `CharArray.max()` to obtain `Char?`.
 * @see kotlin.collections.max */
fun CharArray.max(): Char?

/** Use `CharArray.maxBy(selector: (Char) -> R)` to obtain `Char`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> CharArray.maxBy(selector: (Char) -> R): Char

/** Use `CharArray.maxBy(selector: (Char) -> R)` to obtain `Char?`.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> CharArray.maxBy(selector: (Char) -> R): Char?

/** Use `CharArray.maxByOrNull(selector: (Char) -> R)` to obtain `Char?`.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> CharArray.maxByOrNull(selector: (Char) -> R): Char?

/** Use `CharArray.maxOf(selector: (Char) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun CharArray.maxOf(selector: (Char) -> Double): Double

/** Use `CharArray.maxOf(selector: (Char) -> Float)` to obtain `Float`.
 * @see kotlin.collections.maxOf */
fun CharArray.maxOf(selector: (Char) -> Float): Float

/** Use `CharArray.maxOf(selector: (Char) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> CharArray.maxOf(selector: (Char) -> R): R

/** Use `CharArray.maxOfOrNull(selector: (Char) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun CharArray.maxOfOrNull(selector: (Char) -> Double): Double?

/** Use `CharArray.maxOfOrNull(selector: (Char) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.maxOfOrNull */
fun CharArray.maxOfOrNull(selector: (Char) -> Float): Float?

/** Use `CharArray.maxOfOrNull(selector: (Char) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> CharArray.maxOfOrNull(selector: (Char) -> R): R?

/** Use `CharArray.maxOfWith(comparator: Comparator<in R>, selector: (Char) -> R)` to obtain `R`.
 * @see kotlin.collections.maxOfWith */
fun <R> CharArray.maxOfWith(comparator: Comparator<in R>, selector: (Char) -> R): R

/** Use `CharArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Char) -> R)` to obtain `R?`.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> CharArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Char) -> R): R?

/** Use `CharArray.maxOrNull()` to obtain `Char?`.
 * @see kotlin.collections.maxOrNull */
fun CharArray.maxOrNull(): Char?

/** Use `CharArray.maxWith(comparator: Comparator<in Char>)` to obtain `Char`.
 * @see kotlin.collections.maxWith */
fun CharArray.maxWith(comparator: Comparator<in Char>): Char

/** Use `CharArray.maxWith(comparator: Comparator<in Char>)` to obtain `Char?`.
 * @see kotlin.collections.maxWith */
fun CharArray.maxWith(comparator: Comparator<in Char>): Char?

/** Use `CharArray.maxWithOrNull(comparator: Comparator<in Char>)` to obtain `Char?`.
 * @see kotlin.collections.maxWithOrNull */
fun CharArray.maxWithOrNull(comparator: Comparator<in Char>): Char?

/** Use `CharArray.min()` to obtain `Char`.
 * @see kotlin.collections.min */
fun CharArray.min(): Char

/** Use `CharArray.min()` to obtain `Char?`.
 * @see kotlin.collections.min */
fun CharArray.min(): Char?

/** Use `CharArray.minBy(selector: (Char) -> R)` to obtain `Char`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> CharArray.minBy(selector: (Char) -> R): Char

/** Use `CharArray.minBy(selector: (Char) -> R)` to obtain `Char?`.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> CharArray.minBy(selector: (Char) -> R): Char?

/** Use `CharArray.minByOrNull(selector: (Char) -> R)` to obtain `Char?`.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> CharArray.minByOrNull(selector: (Char) -> R): Char?

/** Use `CharArray.minOf(selector: (Char) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun CharArray.minOf(selector: (Char) -> Double): Double

/** Use `CharArray.minOf(selector: (Char) -> Float)` to obtain `Float`.
 * @see kotlin.collections.minOf */
fun CharArray.minOf(selector: (Char) -> Float): Float

/** Use `CharArray.minOf(selector: (Char) -> R)` to obtain `R`.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> CharArray.minOf(selector: (Char) -> R): R

/** Use `CharArray.minOfOrNull(selector: (Char) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun CharArray.minOfOrNull(selector: (Char) -> Double): Double?

/** Use `CharArray.minOfOrNull(selector: (Char) -> Float)` to obtain `Float?`.
 * @see kotlin.collections.minOfOrNull */
fun CharArray.minOfOrNull(selector: (Char) -> Float): Float?

/** Use `CharArray.minOfOrNull(selector: (Char) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> CharArray.minOfOrNull(selector: (Char) -> R): R?

/** Use `CharArray.minOfWith(comparator: Comparator<in R>, selector: (Char) -> R)` to obtain `R`.
 * @see kotlin.collections.minOfWith */
fun <R> CharArray.minOfWith(comparator: Comparator<in R>, selector: (Char) -> R): R

/** Use `CharArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Char) -> R)` to obtain `R?`.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> CharArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (Char) -> R): R?

/** Use `CharArray.minOrNull()` to obtain `Char?`.
 * @see kotlin.collections.minOrNull */
fun CharArray.minOrNull(): Char?

/** Use `CharArray.minWith(comparator: Comparator<in Char>)` to obtain `Char`.
 * @see kotlin.collections.minWith */
fun CharArray.minWith(comparator: Comparator<in Char>): Char

/** Use `CharArray.minWith(comparator: Comparator<in Char>)` to obtain `Char?`.
 * @see kotlin.collections.minWith */
fun CharArray.minWith(comparator: Comparator<in Char>): Char?

/** Use `CharArray.minWithOrNull(comparator: Comparator<in Char>)` to obtain `Char?`.
 * @see kotlin.collections.minWithOrNull */
fun CharArray.minWithOrNull(comparator: Comparator<in Char>): Char?

/** Returns true if the array has no elements.
 * @see kotlin.collections.none */
fun CharArray.none(): Boolean

/** Use `CharArray.none(predicate: (Char) -> Boolean)` to obtain `Boolean`.
 * @see kotlin.collections.none */
fun CharArray.none(predicate: (Char) -> Boolean): Boolean

/** Use `CharArray.onEach(action: (Char) -> Unit)` to obtain `CharArray`.
 * @see kotlin.collections.onEach */
fun CharArray.onEach(action: (Char) -> Unit): CharArray

/** Use `CharArray.onEachIndexed(action: (index: Int, Char) -> Unit)` to obtain `CharArray`.
 * @see kotlin.collections.onEachIndexed */
fun CharArray.onEachIndexed(action: (index: Int, Char) -> Unit): CharArray

/** Splits the original array into a pair of lists, where first list contains elements for which predicate yielded true, while second list contains elements for which predicate yielded false.
 * @see kotlin.collections.partition */
fun CharArray.partition(predicate: (Char) -> Boolean): Pair<List<Char>, List<Char>>

/** Returns an array containing all elements of the original array and then the given element.
 * @see kotlin.collections.plus */
fun CharArray.plus(element: Char): CharArray

/** Returns an array containing all elements of the original array and then all elements of the given elements collection.
 * @see kotlin.collections.plus */
fun CharArray.plus(elements: Collection<Char>): CharArray

/** Returns an array containing all elements of the original array and then all elements of the given elements array.
 * @see kotlin.collections.plus */
fun CharArray.plus(elements: CharArray): CharArray

/** Use `CharArray.random()` to obtain `Char`.
 * @see kotlin.collections.random */
fun CharArray.random(): Char

/** Use `CharArray.random(random: Random)` to obtain `Char`.
 * @see kotlin.collections.random */
fun CharArray.random(random: Random): Char

/** Use `CharArray.randomOrNull()` to obtain `Char?`.
 * @see kotlin.collections.randomOrNull */
fun CharArray.randomOrNull(): Char?

/** Use `CharArray.randomOrNull(random: Random)` to obtain `Char?`.
 * @see kotlin.collections.randomOrNull */
fun CharArray.randomOrNull(random: Random): Char?

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.reduce */
fun CharArray.reduce(operation: (acc: Char, Char) -> Char): Char

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original array.
 * @see kotlin.collections.reduceIndexed */
fun CharArray.reduceIndexed(operation: (index: Int, acc: Char, Char) -> Char): Char

/** Use `CharArray.reduceIndexedOrNull(operation: (index: Int, acc: Char, Char) -> Char)` to obtain `Char?`.
 * @see kotlin.collections.reduceIndexedOrNull */
fun CharArray.reduceIndexedOrNull(operation: (index: Int, acc: Char, Char) -> Char): Char?

/** Use `CharArray.reduceOrNull(operation: (acc: Char, Char) -> Char)` to obtain `Char?`.
 * @see kotlin.collections.reduceOrNull */
fun CharArray.reduceOrNull(operation: (acc: Char, Char) -> Char): Char?

/** Accumulates value starting with the last element and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.reduceRight */
fun CharArray.reduceRight(operation: (Char, acc: Char) -> Char): Char

/** Accumulates value starting with the last element and applying operation from right to left to each element with its index in the original array and current accumulator value.
 * @see kotlin.collections.reduceRightIndexed */
fun CharArray.reduceRightIndexed(operation: (index: Int, Char, acc: Char) -> Char): Char

/** Use `CharArray.reduceRightIndexedOrNull(operation: (index: Int, Char, acc: Char) -> Char)` to obtain `Char?`.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun CharArray.reduceRightIndexedOrNull(operation: (index: Int, Char, acc: Char) -> Char): Char?

/** Use `CharArray.reduceRightOrNull(operation: (Char, acc: Char) -> Char)` to obtain `Char?`.
 * @see kotlin.collections.reduceRightOrNull */
fun CharArray.reduceRightOrNull(operation: (Char, acc: Char) -> Char): Char?

/** Reverses elements in the array in-place.
 * @see kotlin.collections.reverse */
fun CharArray.reverse(): Unit

/** Use `CharArray.reverse(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.reverse */
fun CharArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Returns a list with elements in reversed order.
 * @see kotlin.collections.reversed */
fun CharArray.reversed(): List<Char>

/** Returns an array with elements of this array in reversed order.
 * @see kotlin.collections.reversedArray */
fun CharArray.reversedArray(): CharArray

/** Use `CharArray.runningFold(initial: R, operation: (acc: R, Char) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFold */
fun <R> CharArray.runningFold(initial: R, operation: (acc: R, Char) -> R): List<R>

/** Use `CharArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> CharArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with the first element of this array.
 * @see kotlin.collections.runningReduce */
fun CharArray.runningReduce(operation: (acc: Char, Char) -> Char): List<Char>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original array and current accumulator value that starts with the first element of this array.
 * @see kotlin.collections.runningReduceIndexed */
fun CharArray.runningReduceIndexed(operation: (index: Int, acc: Char, Char) -> Char): List<Char>

/** Use `CharArray.scan(initial: R, operation: (acc: R, Char) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scan */
fun <R> CharArray.scan(initial: R, operation: (acc: R, Char) -> R): List<R>

/** Use `CharArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R)` to obtain `List<R>`.
 * @see kotlin.collections.scanIndexed */
fun <R> CharArray.scanIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R): List<R>

/** Use `CharArray.shuffle()` for its side effects.
 * @see kotlin.collections.shuffle */
fun CharArray.shuffle(): Unit

/** Use `CharArray.shuffle(random: Random)` for its side effects.
 * @see kotlin.collections.shuffle */
fun CharArray.shuffle(random: Random): Unit

/** Returns the single element, or throws an exception if the array is empty or has more than one element.
 * @see kotlin.collections.single */
fun CharArray.single(): Char

/** Use `CharArray.single(predicate: (Char) -> Boolean)` to obtain `Char`.
 * @see kotlin.collections.single */
fun CharArray.single(predicate: (Char) -> Boolean): Char

/** Returns single element, or null if the array is empty or has more than one element.
 * @see kotlin.collections.singleOrNull */
fun CharArray.singleOrNull(): Char?

/** Use `CharArray.singleOrNull(predicate: (Char) -> Boolean)` to obtain `Char?`.
 * @see kotlin.collections.singleOrNull */
fun CharArray.singleOrNull(predicate: (Char) -> Boolean): Char?

/** Use `CharArray.slice(indices: IntRange)` to obtain `List<Char>`.
 * @see kotlin.collections.slice */
fun CharArray.slice(indices: IntRange): List<Char>

/** Use `CharArray.slice(indices: Iterable<Int>)` to obtain `List<Char>`.
 * @see kotlin.collections.slice */
fun CharArray.slice(indices: Iterable<Int>): List<Char>

/** Returns an array containing elements of this array at specified indices.
 * @see kotlin.collections.sliceArray */
fun CharArray.sliceArray(indices: Collection<Int>): CharArray

/** Returns an array containing elements at indices in the specified indices range.
 * @see kotlin.collections.sliceArray */
fun CharArray.sliceArray(indices: IntRange): CharArray

/** Sorts a range in the array in-place.
 * @see kotlin.collections.sort */
fun CharArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Sorts the array in-place.
 * @see kotlin.collections.sort */
fun CharArray.sort(): Unit

/** Warning since 1.6
 * @see kotlin.collections.sort */
fun CharArray.sort(noinline comparison: (a: Char, b: Char) -> Int): Unit

/** Sorts elements in the array in-place descending according to their natural sort order.
 * @see kotlin.collections.sortDescending */
fun CharArray.sortDescending(): Unit

/** Use `CharArray.sortDescending(fromIndex: Int, toIndex: Int)` for its side effects.
 * @see kotlin.collections.sortDescending */
fun CharArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Returns a list of all elements sorted according to their natural sort order.
 * @see kotlin.collections.sorted */
fun CharArray.sorted(): List<Char>

/** Returns an array with all elements of this array sorted according to their natural sort order.
 * @see kotlin.collections.sortedArray */
fun CharArray.sortedArray(): CharArray

/** Returns an array with all elements of this array sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedArrayDescending */
fun CharArray.sortedArrayDescending(): CharArray

/** Returns a list of all elements sorted according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortedBy */
fun <R : Comparable<R>> CharArray.sortedBy(crossinline selector: (Char) -> R?): List<Char>

/** Returns a list of all elements sorted descending according to natural sort order of the value returned by specified selector function.
 * @see kotlin.collections.sortedByDescending */
fun <R : Comparable<R>> CharArray.sortedByDescending(crossinline selector: (Char) -> R?): List<Char>

/** Returns a list of all elements sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedDescending */
fun CharArray.sortedDescending(): List<Char>

/** Returns a list of all elements sorted according to the specified comparator.
 * @see kotlin.collections.sortedWith */
fun CharArray.sortedWith(comparator: Comparator<in Char>): List<Char>

/** Returns a set containing all elements that are contained by this array and not contained by the specified collection.
 * @see kotlin.collections.subtract */
fun CharArray.subtract(other: Iterable<Char>): Set<Char>

/** Warning since 1.5
 * @see kotlin.collections.sumBy */
fun CharArray.sumBy(selector: (Char) -> Int): Int

/** Warning since 1.5
 * @see kotlin.collections.sumByDouble */
fun CharArray.sumByDouble(selector: (Char) -> Double): Double

/** Use `CharArray.sumOf(selector: (Char) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> Double): Double

/** Use `CharArray.sumOf(selector: (Char) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> Int): Int

/** Use `CharArray.sumOf(selector: (Char) -> Long)` to obtain `Long`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> Long): Long

/** Use `CharArray.sumOf(selector: (Char) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> UInt): UInt

/** Use `CharArray.sumOf(selector: (Char) -> ULong)` to obtain `ULong`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> ULong): ULong

/** Use `CharArray.sumOf(selector: (Char) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> BigDecimal): BigDecimal

/** Use `CharArray.sumOf(selector: (Char) -> BigInteger)` to obtain `BigInteger`.
 * @see kotlin.collections.sumOf */
fun CharArray.sumOf(selector: (Char) -> BigInteger): BigInteger

/** Use `CharArray.take(n: Int)` to obtain `List<Char>`.
 * @see kotlin.collections.take */
fun CharArray.take(n: Int): List<Char>

/** Use `CharArray.takeLast(n: Int)` to obtain `List<Char>`.
 * @see kotlin.collections.takeLast */
fun CharArray.takeLast(n: Int): List<Char>

/** Use `CharArray.takeLastWhile(predicate: (Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.takeLastWhile */
fun CharArray.takeLastWhile(predicate: (Char) -> Boolean): List<Char>

/** Use `CharArray.takeWhile(predicate: (Char) -> Boolean)` to obtain `List<Char>`.
 * @see kotlin.collections.takeWhile */
fun CharArray.takeWhile(predicate: (Char) -> Boolean): List<Char>

/** Use `CharArray.toCollection(destination: C)` to obtain `C`.
 * @see kotlin.collections.toCollection */
fun <C : MutableCollection<in Char>> CharArray.toCollection(destination: C): C

/** Use `CharArray.toHashSet()` to obtain `HashSet<Char>`.
 * @see kotlin.collections.toHashSet */
fun CharArray.toHashSet(): HashSet<Char>

/** Use `CharArray.toList()` to obtain `List<Char>`.
 * @see kotlin.collections.toList */
fun CharArray.toList(): List<Char>

/** Returns a new MutableList filled with all elements of this array.
 * @see kotlin.collections.toMutableList */
fun CharArray.toMutableList(): MutableList<Char>

/** Returns a new MutableSet containing all distinct elements from the given array.
 * @see kotlin.collections.toMutableSet */
fun CharArray.toMutableSet(): MutableSet<Char>

/** Returns a Set of all elements.
 * @see kotlin.collections.toSet */
fun CharArray.toSet(): Set<Char>

/** Use `CharArray.toSortedSet()` to obtain `SortedSet<Char>`.
 * @see kotlin.collections.toSortedSet */
fun CharArray.toSortedSet(): SortedSet<Char>

/** Returns a typed object array containing all of the elements of this primitive array.
 * @see kotlin.collections.toTypedArray */
fun CharArray.toTypedArray(): Array<Char>

/** Returns a set containing all distinct elements from both collections.
 * @see kotlin.collections.union */
fun CharArray.union(other: Iterable<Char>): Set<Char>

/** Returns a lazy Iterable that wraps each element of the original array into an IndexedValue containing the index of that element and the element itself.
 * @see kotlin.collections.withIndex */
fun CharArray.withIndex(): Iterable<IndexedValue<Char>>

/** Use `CharArray.zip(other: Array<out R>)` to obtain `List<Pair<Char, R>>`.
 * @see kotlin.collections.zip */
fun <R> CharArray.zip(other: Array<out R>): List<Pair<Char, R>>

/** Returns a list of pairs built from the elements of this array and the other array with the same index. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun CharArray.zip(other: CharArray): List<Pair<Char, Char>>

/** Returns a list of values built from the elements of this array and the other array with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <R, V> CharArray.zip(other: Array<out R>, transform: (a: Char, b: R) -> V): List<V>

/** Returns a list of pairs built from the elements of this collection and other array with the same index. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <R> CharArray.zip(other: Iterable<R>): List<Pair<Char, R>>

/** Returns a list of values built from the elements of this array and the other collection with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <R, V> CharArray.zip(other: Iterable<R>, transform: (a: Char, b: R) -> V): List<V>

/** Returns a list of values built from the elements of this array and the other array with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest array.
 * @see kotlin.collections.zip */
fun <V> CharArray.zip(other: CharArray, transform: (a: Char, b: Char) -> V): List<V>
