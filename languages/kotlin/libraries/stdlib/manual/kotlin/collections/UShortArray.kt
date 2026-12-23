package kotlin.collections

/** Returns true if all elements match the given predicate.
 * @see kotlin.collections.all */
fun UShortArray.all(predicate: (UShort) -> Boolean): Boolean

/** Returns true if all elements in the array are distinct from each other, that is, no two elements are equal.
 * @see kotlin.collections.allDistinct */
fun UShortArray.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the array are distinct from each other.
 * @see kotlin.collections.allDistinctBy */
fun <K> UShortArray.allDistinctBy(selector: (UShort) -> K): Boolean

/** Returns true if all elements in the array are equal to each other.
 * @see kotlin.collections.allEqual */
fun UShortArray.allEqual(): Boolean

/** Returns true if all elements in the array yield the same value produced by the given selector function.
 * @see kotlin.collections.allEqualBy */
fun <K> UShortArray.allEqualBy(selector: (UShort) -> K): Boolean

/** Returns true if array has at least one element.
 * @see kotlin.collections.any */
fun UShortArray.any(): Boolean

/** Returns true if at least one element matches the given predicate.
 * @see kotlin.collections.any */
fun UShortArray.any(predicate: (UShort) -> Boolean): Boolean

/** Returns a List that wraps the original array.
 * @see kotlin.collections.asList */
fun UShortArray.asList(): List<UShort>

/** Returns an array of type ShortArray, which is a view of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.asShortArray */
fun UShortArray.asShortArray(): ShortArray

/** Returns a Map where keys are elements from the given array and values are produced by the valueSelector function applied to each element.
 * @see kotlin.collections.associateWith */
fun <V> UShortArray.associateWith(valueSelector: (UShort) -> V): Map<UShort, V>

/** Populates and returns the destination mutable map with key-value pairs for each element of the given array, where key is the element itself and value is provided by the valueSelector function applied to that key.
 * @see kotlin.collections.associateWithTo */
fun <V, M : MutableMap<in UShort, in V>> UShortArray.associateWithTo(destination: M, valueSelector: (UShort) -> V): M

/** Searches the array or the range of the array for the provided element using the binary search algorithm. The array is expected to be sorted, otherwise the result is undefined.
 * @see kotlin.collections.binarySearch */
fun UShortArray.binarySearch(element: UShort, fromIndex: Int = 0, toIndex: Int = size): Int

/** Returns 1st element from the array.
 * @see kotlin.collections.component1 */
fun UShortArray.component1(): UShort

/** Returns 2nd element from the array.
 * @see kotlin.collections.component2 */
fun UShortArray.component2(): UShort

/** Returns 3rd element from the array.
 * @see kotlin.collections.component3 */
fun UShortArray.component3(): UShort

/** Returns 4th element from the array.
 * @see kotlin.collections.component4 */
fun UShortArray.component4(): UShort

/** Returns 5th element from the array.
 * @see kotlin.collections.component5 */
fun UShortArray.component5(): UShort

/** Use `UShortArray?.contentEquals(other: UShortArray?)` to obtain `Boolean`.
 * @see kotlin.collections.contentEquals */
fun UShortArray?.contentEquals(other: UShortArray?): Boolean

/** Use `UShortArray?.contentHashCode()` to obtain `Int`.
 * @see kotlin.collections.contentHashCode */
fun UShortArray?.contentHashCode(): Int

/** Use `UShortArray?.contentToString()` to obtain `String`.
 * @see kotlin.collections.contentToString */
fun UShortArray?.contentToString(): String

/** Use `UShortArray.copyInto(destination: UShortArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size)` to obtain `UShortArray`.
 * @see kotlin.collections.copyInto */
fun UShortArray.copyInto(destination: UShortArray, destinationOffset: Int = 0, startIndex: Int = 0, endIndex: Int = size): UShortArray

/** Returns new array which is a copy of the original array.
 * @see kotlin.collections.copyOf */
fun UShortArray.copyOf(): UShortArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with zero values if necessary.
 * @see kotlin.collections.copyOf */
fun UShortArray.copyOf(newSize: Int): UShortArray

/** Returns new array which is a copy of the original array, resized to the given newSize. The copy is either truncated or padded at the end with values calculated by calling the specified init function.
 * @see kotlin.collections.copyOf */
fun UShortArray.copyOf(newSize: Int, init: (Int) -> UShort): UShortArray

/** Returns a new array which is a copy of the specified range of the original array.
 * @see kotlin.collections.copyOfRange */
fun UShortArray.copyOfRange(fromIndex: Int, toIndex: Int): UShortArray

/** Returns the number of elements matching the given predicate.
 * @see kotlin.collections.count */
fun UShortArray.count(predicate: (UShort) -> Boolean): Int

/** Returns a list containing all elements except first n elements.
 * @see kotlin.collections.drop */
fun UShortArray.drop(n: Int): List<UShort>

/** Returns a list containing all elements except last n elements.
 * @see kotlin.collections.dropLast */
fun UShortArray.dropLast(n: Int): List<UShort>

/** Returns a list containing all elements except last elements that satisfy the given predicate.
 * @see kotlin.collections.dropLastWhile */
fun UShortArray.dropLastWhile(predicate: (UShort) -> Boolean): List<UShort>

/** Returns a list containing all elements except first elements that satisfy the given predicate.
 * @see kotlin.collections.dropWhile */
fun UShortArray.dropWhile(predicate: (UShort) -> Boolean): List<UShort>

/** Returns an element at the given index or throws an IndexOutOfBoundsException if the index is out of bounds of this array.
 * @see kotlin.collections.elementAt */
fun UShortArray.elementAt(index: Int): UShort

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this array.
 * @see kotlin.collections.elementAtOrElse */
fun UShortArray.elementAtOrElse(index: Int, defaultValue: (Int) -> UShort): UShort

/** Returns an element at the given index or null if the index is out of bounds of this array.
 * @see kotlin.collections.elementAtOrNull */
fun UShortArray.elementAtOrNull(index: Int): UShort?

/** Use `UShortArray.fill(element: UShort, fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.fill */
fun UShortArray.fill(element: UShort, fromIndex: Int = 0, toIndex: Int = size): Unit

/** Returns a list containing only elements matching the given predicate.
 * @see kotlin.collections.filter */
fun UShortArray.filter(predicate: (UShort) -> Boolean): List<UShort>

/** Returns a list containing only elements matching the given predicate.
 * @see kotlin.collections.filterIndexed */
fun UShortArray.filterIndexed(predicate: (index: Int, UShort) -> Boolean): List<UShort>

/** Appends all elements matching the given predicate to the given destination.
 * @see kotlin.collections.filterIndexedTo */
fun <C : MutableCollection<in UShort>> UShortArray.filterIndexedTo(destination: C, predicate: (index: Int, UShort) -> Boolean): C

/** Returns a list containing all elements not matching the given predicate.
 * @see kotlin.collections.filterNot */
fun UShortArray.filterNot(predicate: (UShort) -> Boolean): List<UShort>

/** Appends all elements not matching the given predicate to the given destination.
 * @see kotlin.collections.filterNotTo */
fun <C : MutableCollection<in UShort>> UShortArray.filterNotTo(destination: C, predicate: (UShort) -> Boolean): C

/** Appends all elements matching the given predicate to the given destination.
 * @see kotlin.collections.filterTo */
fun <C : MutableCollection<in UShort>> UShortArray.filterTo(destination: C, predicate: (UShort) -> Boolean): C

/** Returns the first element matching the given predicate, or null if no such element was found.
 * @see kotlin.collections.find */
fun UShortArray.find(predicate: (UShort) -> Boolean): UShort?

/** Returns the last element matching the given predicate, or null if no such element was found.
 * @see kotlin.collections.findLast */
fun UShortArray.findLast(predicate: (UShort) -> Boolean): UShort?

/** Returns the first element.
 * @see kotlin.collections.first */
fun UShortArray.first(): UShort

/** Returns the first element matching the given predicate.
 * @see kotlin.collections.first */
fun UShortArray.first(predicate: (UShort) -> Boolean): UShort

/** Returns the first element, or null if the array is empty.
 * @see kotlin.collections.firstOrNull */
fun UShortArray.firstOrNull(): UShort?

/** Returns the first element matching the given predicate, or null if element was not found.
 * @see kotlin.collections.firstOrNull */
fun UShortArray.firstOrNull(predicate: (UShort) -> Boolean): UShort?

/** Returns a single list of all elements yielded from results of transform function being invoked on each element of original array.
 * @see kotlin.collections.flatMap */
fun <R> UShortArray.flatMap(transform: (UShort) -> Iterable<R>): List<R>

/** Returns a single list of all elements yielded from results of transform function being invoked on each element and its index in the original array.
 * @see kotlin.collections.flatMapIndexed */
fun <R> UShortArray.flatMapIndexed(transform: (index: Int, UShort) -> Iterable<R>): List<R>

/** Appends all elements yielded from results of transform function being invoked on each element and its index in the original array, to the given destination.
 * @see kotlin.collections.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> UShortArray.flatMapIndexedTo(destination: C, transform: (index: Int, UShort) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original array, to the given destination.
 * @see kotlin.collections.flatMapTo */
fun <R, C : MutableCollection<in R>> UShortArray.flatMapTo(destination: C, transform: (UShort) -> Iterable<R>): C

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.fold */
fun <R> UShortArray.fold(initial: R, operation: (acc: R, UShort) -> R): R

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element with its index in the original array.
 * @see kotlin.collections.foldIndexed */
fun <R> UShortArray.foldIndexed(initial: R, operation: (index: Int, acc: R, UShort) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.foldRight */
fun <R> UShortArray.foldRight(initial: R, operation: (UShort, acc: R) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each element with its index in the original array and current accumulator value.
 * @see kotlin.collections.foldRightIndexed */
fun <R> UShortArray.foldRightIndexed(initial: R, operation: (index: Int, UShort, acc: R) -> R): R

/** Performs the given action on each element.
 * @see kotlin.collections.forEach */
fun UShortArray.forEach(action: (UShort) -> Unit): Unit

/** Performs the given action on each element, providing sequential index with the element.
 * @see kotlin.collections.forEachIndexed */
fun UShortArray.forEachIndexed(action: (index: Int, UShort) -> Unit): Unit

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this array.
 * @see kotlin.collections.getOrElse */
fun UShortArray.getOrElse(index: Int, defaultValue: (Int) -> UShort): UShort

/** Returns an element at the given index or null if the index is out of bounds of this array.
 * @see kotlin.collections.getOrNull */
fun UShortArray.getOrNull(index: Int): UShort?

/** Groups elements of the original array by the key returned by the given keySelector function applied to each element and returns a map where each group key is associated with a list of corresponding elements.
 * @see kotlin.collections.groupBy */
fun <K> UShortArray.groupBy(keySelector: (UShort) -> K): Map<K, List<UShort>>

/** Groups values returned by the valueTransform function applied to each element of the original array by the key returned by the given keySelector function applied to the element and returns a map where each group key is associated with a list of corresponding values.
 * @see kotlin.collections.groupBy */
fun <K, V> UShortArray.groupBy(keySelector: (UShort) -> K, valueTransform: (UShort) -> V): Map<K, List<V>>

/** Groups elements of the original array by the key returned by the given keySelector function applied to each element and puts to the destination map each group key associated with a list of corresponding elements.
 * @see kotlin.collections.groupByTo */
fun <K, M : MutableMap<in K, MutableList<UShort>>> UShortArray.groupByTo(destination: M, keySelector: (UShort) -> K): M

/** Groups values returned by the valueTransform function applied to each element of the original array by the key returned by the given keySelector function applied to the element and puts to the destination map each group key associated with a list of corresponding values.
 * @see kotlin.collections.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> UShortArray.groupByTo(destination: M, keySelector: (UShort) -> K, valueTransform: (UShort) -> V): M

/** Returns first index of element, or -1 if the array does not contain element.
 * @see kotlin.collections.indexOf */
fun UShortArray.indexOf(element: UShort): Int

/** Returns index of the first element matching the given predicate, or -1 if the array does not contain such element.
 * @see kotlin.collections.indexOfFirst */
fun UShortArray.indexOfFirst(predicate: (UShort) -> Boolean): Int

/** Returns index of the last element matching the given predicate, or -1 if the array does not contain such element.
 * @see kotlin.collections.indexOfLast */
fun UShortArray.indexOfLast(predicate: (UShort) -> Boolean): Int

/** Returns the range of valid indices for the array.
 * @see kotlin.collections.indices */
val UShortArray.indices: IntRange

/** Returns true if each element in the array is less than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSorted */
fun UShortArray.isSorted(): Boolean

/** Returns true if each element in the array yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedBy */
fun <R : Comparable<R>> UShortArray.isSortedBy(selector: (UShort) -> R?): Boolean

/** Returns true if each element in the array yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.collections.isSortedByDescending */
fun <R : Comparable<R>> UShortArray.isSortedByDescending(selector: (UShort) -> R?): Boolean

/** Returns true if each element in the array is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.collections.isSortedDescending */
fun UShortArray.isSortedDescending(): Boolean

/** Returns true if each element in the array is less than or equal to the following element according to the specified comparator.
 * @see kotlin.collections.isSortedWith */
fun UShortArray.isSortedWith(comparator: Comparator<in UShort>): Boolean

/** Returns the last element.
 * @see kotlin.collections.last */
fun UShortArray.last(): UShort

/** Returns the last element matching the given predicate.
 * @see kotlin.collections.last */
fun UShortArray.last(predicate: (UShort) -> Boolean): UShort

/** Returns the last valid index for the array.
 * @see kotlin.collections.lastIndex */
val UShortArray.lastIndex: Int

/** Returns last index of element, or -1 if the array does not contain element.
 * @see kotlin.collections.lastIndexOf */
fun UShortArray.lastIndexOf(element: UShort): Int

/** Returns the last element, or null if the array is empty.
 * @see kotlin.collections.lastOrNull */
fun UShortArray.lastOrNull(): UShort?

/** Returns the last element matching the given predicate, or null if no such element was found.
 * @see kotlin.collections.lastOrNull */
fun UShortArray.lastOrNull(predicate: (UShort) -> Boolean): UShort?

/** Returns a list containing the results of applying the given transform function to each element in the original array.
 * @see kotlin.collections.map */
fun <R> UShortArray.map(transform: (UShort) -> R): List<R>

/** Returns a list containing the results of applying the given transform function to each element and its index in the original array.
 * @see kotlin.collections.mapIndexed */
fun <R> UShortArray.mapIndexed(transform: (index: Int, UShort) -> R): List<R>

/** Applies the given transform function to each element and its index in the original array and appends the results to the given destination.
 * @see kotlin.collections.mapIndexedTo */
fun <R, C : MutableCollection<in R>> UShortArray.mapIndexedTo(destination: C, transform: (index: Int, UShort) -> R): C

/** Applies the given transform function to each element of the original array and appends the results to the given destination.
 * @see kotlin.collections.mapTo */
fun <R, C : MutableCollection<in R>> UShortArray.mapTo(destination: C, transform: (UShort) -> R): C

/** Returns the largest element.
 * @see kotlin.collections.max */
fun UShortArray.max(): UShort

/** Warning since 1.4
 * @see kotlin.collections.max */
fun UShortArray.max(): UShort?

/** Returns the first element yielding the largest value of the given selector function.
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> UShortArray.maxBy(selector: (UShort) -> R): UShort

/** Warning since 1.4
 * @see kotlin.collections.maxBy */
fun <R : Comparable<R>> UShortArray.maxBy(selector: (UShort) -> R): UShort?

/** Returns the first element yielding the largest value of the given selector function or null if there are no elements.
 * @see kotlin.collections.maxByOrNull */
fun <R : Comparable<R>> UShortArray.maxByOrNull(selector: (UShort) -> R): UShort?

/** Use `UShortArray.maxOf(selector: (UShort) -> Double)` to obtain `Double`.
 * @see kotlin.collections.maxOf */
fun UShortArray.maxOf(selector: (UShort) -> Double): Double

/** Returns the largest value among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.maxOf */
fun UShortArray.maxOf(selector: (UShort) -> Float): Float

/** Returns the largest value among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.maxOf */
fun <R : Comparable<R>> UShortArray.maxOf(selector: (UShort) -> R): R

/** Use `UShortArray.maxOfOrNull(selector: (UShort) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.maxOfOrNull */
fun UShortArray.maxOfOrNull(selector: (UShort) -> Double): Double?

/** Returns the largest value among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.maxOfOrNull */
fun UShortArray.maxOfOrNull(selector: (UShort) -> Float): Float?

/** Returns the largest value among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.maxOfOrNull */
fun <R : Comparable<R>> UShortArray.maxOfOrNull(selector: (UShort) -> R): R?

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.maxOfWith */
fun <R> UShortArray.maxOfWith(comparator: Comparator<in R>, selector: (UShort) -> R): R

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.maxOfWithOrNull */
fun <R> UShortArray.maxOfWithOrNull(comparator: Comparator<in R>, selector: (UShort) -> R): R?

/** Returns the largest element or null if the array is empty.
 * @see kotlin.collections.maxOrNull */
fun UShortArray.maxOrNull(): UShort?

/** Returns the first element having the largest value according to the provided comparator.
 * @see kotlin.collections.maxWith */
fun UShortArray.maxWith(comparator: Comparator<in UShort>): UShort

/** Warning since 1.4
 * @see kotlin.collections.maxWith */
fun UShortArray.maxWith(comparator: Comparator<in UShort>): UShort?

/** Returns the first element having the largest value according to the provided comparator or null if there are no elements.
 * @see kotlin.collections.maxWithOrNull */
fun UShortArray.maxWithOrNull(comparator: Comparator<in UShort>): UShort?

/** Returns the smallest element.
 * @see kotlin.collections.min */
fun UShortArray.min(): UShort

/** Warning since 1.4
 * @see kotlin.collections.min */
fun UShortArray.min(): UShort?

/** Returns the first element yielding the smallest value of the given selector function.
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> UShortArray.minBy(selector: (UShort) -> R): UShort

/** Warning since 1.4
 * @see kotlin.collections.minBy */
fun <R : Comparable<R>> UShortArray.minBy(selector: (UShort) -> R): UShort?

/** Returns the first element yielding the smallest value of the given selector function or null if there are no elements.
 * @see kotlin.collections.minByOrNull */
fun <R : Comparable<R>> UShortArray.minByOrNull(selector: (UShort) -> R): UShort?

/** Use `UShortArray.minOf(selector: (UShort) -> Double)` to obtain `Double`.
 * @see kotlin.collections.minOf */
fun UShortArray.minOf(selector: (UShort) -> Double): Double

/** Returns the smallest value among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.minOf */
fun UShortArray.minOf(selector: (UShort) -> Float): Float

/** Returns the smallest value among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.minOf */
fun <R : Comparable<R>> UShortArray.minOf(selector: (UShort) -> R): R

/** Use `UShortArray.minOfOrNull(selector: (UShort) -> Double)` to obtain `Double?`.
 * @see kotlin.collections.minOfOrNull */
fun UShortArray.minOfOrNull(selector: (UShort) -> Double): Double?

/** Returns the smallest value among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.minOfOrNull */
fun UShortArray.minOfOrNull(selector: (UShort) -> Float): Float?

/** Returns the smallest value among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.minOfOrNull */
fun <R : Comparable<R>> UShortArray.minOfOrNull(selector: (UShort) -> R): R?

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.minOfWith */
fun <R> UShortArray.minOfWith(comparator: Comparator<in R>, selector: (UShort) -> R): R

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the array or null if the array is empty.
 * @see kotlin.collections.minOfWithOrNull */
fun <R> UShortArray.minOfWithOrNull(comparator: Comparator<in R>, selector: (UShort) -> R): R?

/** Returns the smallest element or null if the array is empty.
 * @see kotlin.collections.minOrNull */
fun UShortArray.minOrNull(): UShort?

/** Returns the first element having the smallest value according to the provided comparator.
 * @see kotlin.collections.minWith */
fun UShortArray.minWith(comparator: Comparator<in UShort>): UShort

/** Warning since 1.4
 * @see kotlin.collections.minWith */
fun UShortArray.minWith(comparator: Comparator<in UShort>): UShort?

/** Returns the first element having the smallest value according to the provided comparator or null if there are no elements.
 * @see kotlin.collections.minWithOrNull */
fun UShortArray.minWithOrNull(comparator: Comparator<in UShort>): UShort?

/** Returns true if the array has no elements.
 * @see kotlin.collections.none */
fun UShortArray.none(): Boolean

/** Returns true if no elements match the given predicate.
 * @see kotlin.collections.none */
fun UShortArray.none(predicate: (UShort) -> Boolean): Boolean

/** Performs the given action on each element and returns the array itself afterwards.
 * @see kotlin.collections.onEach */
fun UShortArray.onEach(action: (UShort) -> Unit): UShortArray

/** Performs the given action on each element, providing sequential index with the element, and returns the array itself afterwards.
 * @see kotlin.collections.onEachIndexed */
fun UShortArray.onEachIndexed(action: (index: Int, UShort) -> Unit): UShortArray

/** Returns an array containing all elements of the original array and then the given element.
 * @see kotlin.collections.plus */
fun UShortArray.plus(element: UShort): UShortArray

/** Returns an array containing all elements of the original array and then all elements of the given elements collection.
 * @see kotlin.collections.plus */
fun UShortArray.plus(elements: Collection<UShort>): UShortArray

/** Returns an array containing all elements of the original array and then all elements of the given elements array.
 * @see kotlin.collections.plus */
fun UShortArray.plus(elements: UShortArray): UShortArray

/** Returns a random element from this array.
 * @see kotlin.collections.random */
fun UShortArray.random(): UShort

/** Returns a random element from this array using the specified source of randomness.
 * @see kotlin.collections.random */
fun UShortArray.random(random: Random): UShort

/** Returns a random element from this array, or null if this array is empty.
 * @see kotlin.collections.randomOrNull */
fun UShortArray.randomOrNull(): UShort?

/** Returns a random element from this array using the specified source of randomness, or null if this array is empty.
 * @see kotlin.collections.randomOrNull */
fun UShortArray.randomOrNull(random: Random): UShort?

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.reduce */
fun UShortArray.reduce(operation: (acc: UShort, UShort) -> UShort): UShort

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original array.
 * @see kotlin.collections.reduceIndexed */
fun UShortArray.reduceIndexed(operation: (index: Int, acc: UShort, UShort) -> UShort): UShort

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original array.
 * @see kotlin.collections.reduceIndexedOrNull */
fun UShortArray.reduceIndexedOrNull(operation: (index: Int, acc: UShort, UShort) -> UShort): UShort?

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.collections.reduceOrNull */
fun UShortArray.reduceOrNull(operation: (acc: UShort, UShort) -> UShort): UShort?

/** Accumulates value starting with the last element and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.reduceRight */
fun UShortArray.reduceRight(operation: (UShort, acc: UShort) -> UShort): UShort

/** Accumulates value starting with the last element and applying operation from right to left to each element with its index in the original array and current accumulator value.
 * @see kotlin.collections.reduceRightIndexed */
fun UShortArray.reduceRightIndexed(operation: (index: Int, UShort, acc: UShort) -> UShort): UShort

/** Accumulates value starting with the last element and applying operation from right to left to each element with its index in the original array and current accumulator value.
 * @see kotlin.collections.reduceRightIndexedOrNull */
fun UShortArray.reduceRightIndexedOrNull(operation: (index: Int, UShort, acc: UShort) -> UShort): UShort?

/** Accumulates value starting with the last element and applying operation from right to left to each element and current accumulator value.
 * @see kotlin.collections.reduceRightOrNull */
fun UShortArray.reduceRightOrNull(operation: (UShort, acc: UShort) -> UShort): UShort?

/** Reverses elements of the array in the specified range in-place.
 * @see kotlin.collections.reverse */
fun UShortArray.reverse(fromIndex: Int, toIndex: Int): Unit

/** Reverses elements in the array in-place.
 * @see kotlin.collections.reverse */
fun UShortArray.reverse(): Unit

/** Returns a list with elements in reversed order.
 * @see kotlin.collections.reversed */
fun UShortArray.reversed(): List<UShort>

/** Returns an array with elements of this array in reversed order.
 * @see kotlin.collections.reversedArray */
fun UShortArray.reversedArray(): UShortArray

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with initial value.
 * @see kotlin.collections.runningFold */
fun <R> UShortArray.runningFold(initial: R, operation: (acc: R, UShort) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original array and current accumulator value that starts with initial value.
 * @see kotlin.collections.runningFoldIndexed */
fun <R> UShortArray.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, UShort) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with the first element of this array.
 * @see kotlin.collections.runningReduce */
fun UShortArray.runningReduce(operation: (acc: UShort, UShort) -> UShort): List<UShort>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original array and current accumulator value that starts with the first element of this array.
 * @see kotlin.collections.runningReduceIndexed */
fun UShortArray.runningReduceIndexed(operation: (index: Int, acc: UShort, UShort) -> UShort): List<UShort>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with initial value.
 * @see kotlin.collections.scan */
fun <R> UShortArray.scan(initial: R, operation: (acc: R, UShort) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each element, its index in the original array and current accumulator value that starts with initial value.
 * @see kotlin.collections.scanIndexed */
fun <R> UShortArray.scanIndexed(initial: R, operation: (index: Int, acc: R, UShort) -> R): List<R>

/** Randomly shuffles elements in this array in-place.
 * @see kotlin.collections.shuffle */
fun UShortArray.shuffle(): Unit

/** Randomly shuffles elements in this array in-place using the specified random instance as the source of randomness.
 * @see kotlin.collections.shuffle */
fun UShortArray.shuffle(random: Random): Unit

/** Returns the single element, or throws an exception if the array is empty or has more than one element.
 * @see kotlin.collections.single */
fun UShortArray.single(): UShort

/** Returns the single element matching the given predicate, or throws exception if there is no or more than one matching element.
 * @see kotlin.collections.single */
fun UShortArray.single(predicate: (UShort) -> Boolean): UShort

/** Returns single element, or null if the array is empty or has more than one element.
 * @see kotlin.collections.singleOrNull */
fun UShortArray.singleOrNull(): UShort?

/** Returns the single element matching the given predicate, or null if element was not found or more than one element was found.
 * @see kotlin.collections.singleOrNull */
fun UShortArray.singleOrNull(predicate: (UShort) -> Boolean): UShort?

/** Returns a list containing elements at indices in the specified indices range.
 * @see kotlin.collections.slice */
fun UShortArray.slice(indices: IntRange): List<UShort>

/** Returns a list containing elements at specified indices.
 * @see kotlin.collections.slice */
fun UShortArray.slice(indices: Iterable<Int>): List<UShort>

/** Returns an array containing elements of this array at specified indices.
 * @see kotlin.collections.sliceArray */
fun UShortArray.sliceArray(indices: Collection<Int>): UShortArray

/** Returns an array containing elements at indices in the specified indices range.
 * @see kotlin.collections.sliceArray */
fun UShortArray.sliceArray(indices: IntRange): UShortArray

/** Sorts the array in-place.
 * @see kotlin.collections.sort */
fun UShortArray.sort(): Unit

/** Use `UShortArray.sort(fromIndex: Int = 0, toIndex: Int = size)` for its side effects.
 * @see kotlin.collections.sort */
fun UShortArray.sort(fromIndex: Int = 0, toIndex: Int = size): Unit

/** Sorts elements of the array in the specified range in-place. The elements are sorted descending according to their natural sort order.
 * @see kotlin.collections.sortDescending */
fun UShortArray.sortDescending(fromIndex: Int, toIndex: Int): Unit

/** Sorts elements in the array in-place descending according to their natural sort order.
 * @see kotlin.collections.sortDescending */
fun UShortArray.sortDescending(): Unit

/** Returns a list of all elements sorted according to their natural sort order.
 * @see kotlin.collections.sorted */
fun UShortArray.sorted(): List<UShort>

/** Returns an array with all elements of this array sorted according to their natural sort order.
 * @see kotlin.collections.sortedArray */
fun UShortArray.sortedArray(): UShortArray

/** Returns an array with all elements of this array sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedArrayDescending */
fun UShortArray.sortedArrayDescending(): UShortArray

/** Returns a list of all elements sorted descending according to their natural sort order.
 * @see kotlin.collections.sortedDescending */
fun UShortArray.sortedDescending(): List<UShort>

/** Returns the sum of all elements in the array.
 * @see kotlin.collections.sum */
fun UShortArray.sum(): UInt

/** Warning since 1.5
 * @see kotlin.collections.sumBy */
fun UShortArray.sumBy(selector: (UShort) -> UInt): UInt

/** Warning since 1.5
 * @see kotlin.collections.sumByDouble */
fun UShortArray.sumByDouble(selector: (UShort) -> Double): Double

/** Use `UShortArray.sumOf(selector: (UShort) -> Double)` to obtain `Double`.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> Double): Double

/** Use `UShortArray.sumOf(selector: (UShort) -> Int)` to obtain `Int`.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> Int): Int

/** Returns the sum of all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> Long): Long

/** Use `UShortArray.sumOf(selector: (UShort) -> UInt)` to obtain `UInt`.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> UInt): UInt

/** Returns the sum of all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> ULong): ULong

/** Use `UShortArray.sumOf(selector: (UShort) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> BigDecimal): BigDecimal

/** Returns the sum of all values produced by selector function applied to each element in the array.
 * @see kotlin.collections.sumOf */
fun UShortArray.sumOf(selector: (UShort) -> BigInteger): BigInteger

/** Returns a list containing first n elements.
 * @see kotlin.collections.take */
fun UShortArray.take(n: Int): List<UShort>

/** Returns a list containing last n elements.
 * @see kotlin.collections.takeLast */
fun UShortArray.takeLast(n: Int): List<UShort>

/** Returns a list containing last elements satisfying the given predicate.
 * @see kotlin.collections.takeLastWhile */
fun UShortArray.takeLastWhile(predicate: (UShort) -> Boolean): List<UShort>

/** Returns a list containing first elements satisfying the given predicate.
 * @see kotlin.collections.takeWhile */
fun UShortArray.takeWhile(predicate: (UShort) -> Boolean): List<UShort>

/** Returns an array of type ShortArray, which is a copy of this array where each element is a signed reinterpretation of the corresponding element of this array.
 * @see kotlin.collections.toShortArray */
fun UShortArray.toShortArray(): ShortArray

/** Returns a typed object array containing all of the elements of this primitive array.
 * @see kotlin.collections.toTypedArray */
fun UShortArray.toTypedArray(): Array<UShort>

/** Returns a lazy Iterable that wraps each element of the original array into an IndexedValue containing the index of that element and the element itself.
 * @see kotlin.collections.withIndex */
fun UShortArray.withIndex(): Iterable<IndexedValue<UShort>>

/** Use `UShortArray.zip(other: Array<out R>)` to obtain `List<Pair<UShort, R>>`.
 * @see kotlin.collections.zip */
fun <R> UShortArray.zip(other: Array<out R>): List<Pair<UShort, R>>

/** Returns a list of pairs built from the elements of this array and the other array with the same index. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun UShortArray.zip(other: UShortArray): List<Pair<UShort, UShort>>

/** Returns a list of values built from the elements of this array and the other array with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <R, V> UShortArray.zip(other: Array<out R>, transform: (a: UShort, b: R) -> V): List<V>

/** Returns a list of pairs built from the elements of this collection and other array with the same index. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <R> UShortArray.zip(other: Iterable<R>): List<Pair<UShort, R>>

/** Returns a list of values built from the elements of this array and the other collection with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest collection.
 * @see kotlin.collections.zip */
fun <R, V> UShortArray.zip(other: Iterable<R>, transform: (a: UShort, b: R) -> V): List<V>

/** Returns a list of values built from the elements of this array and the other array with the same index using the provided transform function applied to each pair of elements. The returned list has length of the shortest array.
 * @see kotlin.collections.zip */
fun <V> UShortArray.zip(other: UShortArray, transform: (a: UShort, b: UShort) -> V): List<V>
