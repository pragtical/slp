package kotlin.sequences

/** Returns true if all elements match the given predicate.
 * @see kotlin.sequences.all */
fun <T> Sequence<T>.all(predicate: (T) -> Boolean): Boolean

/** Returns true if all elements in the sequence are distinct from each other, that is, no two elements are equal.
 * @see kotlin.sequences.allDistinct */
fun <T> Sequence<T>.allDistinct(): Boolean

/** Returns true if all values produced by applying the given selector function to the elements in the sequence are distinct from each other.
 * @see kotlin.sequences.allDistinctBy */
fun <T, K> Sequence<T>.allDistinctBy(selector: (T) -> K): Boolean

/** Returns true if all elements in the sequence are equal to each other.
 * @see kotlin.sequences.allEqual */
fun <T> Sequence<T>.allEqual(): Boolean

/** Returns true if all elements in the sequence yield the same value produced by the given selector function.
 * @see kotlin.sequences.allEqualBy */
fun <T, K> Sequence<T>.allEqualBy(selector: (T) -> K): Boolean

/** Returns true if sequence has at least one element.
 * @see kotlin.sequences.any */
fun <T> Sequence<T>.any(): Boolean

/** Returns true if at least one element matches the given predicate.
 * @see kotlin.sequences.any */
fun <T> Sequence<T>.any(predicate: (T) -> Boolean): Boolean

/** Creates an Iterable instance that wraps the original sequence returning its elements when being iterated.
 * @see kotlin.sequences.asIterable */
fun <T> Sequence<T>.asIterable(): Iterable<T>

/** Returns this sequence as a Sequence.
 * @see kotlin.sequences.asSequence */
fun <T> Sequence<T>.asSequence(): Sequence<T>

/** Returns a Map containing key-value pairs provided by transform function applied to elements of the given sequence.
 * @see kotlin.sequences.associate */
fun <T, K, V> Sequence<T>.associate(transform: (T) -> Pair<K, V>): Map<K, V>

/** Returns a Map containing the elements from the given sequence indexed by the key returned from keySelector function applied to each element.
 * @see kotlin.sequences.associateBy */
fun <T, K> Sequence<T>.associateBy(keySelector: (T) -> K): Map<K, T>

/** Returns a Map containing the values provided by valueTransform and indexed by keySelector functions applied to elements of the given sequence.
 * @see kotlin.sequences.associateBy */
fun <T, K, V> Sequence<T>.associateBy(keySelector: (T) -> K, valueTransform: (T) -> V): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function applied to each element of the given sequence and value is the element itself.
 * @see kotlin.sequences.associateByTo */
fun <T, K, M : MutableMap<in K, in T>> Sequence<T>.associateByTo(destination: M, keySelector: (T) -> K): M

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function and and value is provided by the valueTransform function applied to elements of the given sequence.
 * @see kotlin.sequences.associateByTo */
fun <T, K, V, M : MutableMap<in K, in V>> Sequence<T>.associateByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V): M

/** Populates and returns the destination mutable map with key-value pairs provided by transform function applied to each element of the given sequence.
 * @see kotlin.sequences.associateTo */
fun <T, K, V, M : MutableMap<in K, in V>> Sequence<T>.associateTo(destination: M, transform: (T) -> Pair<K, V>): M

/** Returns a Map where keys are elements from the given sequence and values are produced by the valueSelector function applied to each element.
 * @see kotlin.sequences.associateWith */
fun <K, V> Sequence<K>.associateWith(valueSelector: (K) -> V): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs for each element of the given sequence, where key is the element itself and value is provided by the valueSelector function applied to that key.
 * @see kotlin.sequences.associateWithTo */
fun <K, V, M : MutableMap<in K, in V>> Sequence<K>.associateWithTo(destination: M, valueSelector: (K) -> V): M

/** Use `Sequence<Byte>.average()` to obtain `Double`.
 * @see kotlin.sequences.average */
fun Sequence<Byte>.average(): Double

/** Use `Sequence<Short>.average()` to obtain `Double`.
 * @see kotlin.sequences.average */
fun Sequence<Short>.average(): Double

/** Use `Sequence<Int>.average()` to obtain `Double`.
 * @see kotlin.sequences.average */
fun Sequence<Int>.average(): Double

/** Use `Sequence<Long>.average()` to obtain `Double`.
 * @see kotlin.sequences.average */
fun Sequence<Long>.average(): Double

/** Use `Sequence<Float>.average()` to obtain `Double`.
 * @see kotlin.sequences.average */
fun Sequence<Float>.average(): Double

/** Returns an average value of elements in the sequence.
 * @see kotlin.sequences.average */
fun Sequence<Double>.average(): Double

/** Splits this sequence into a sequence of lists each not exceeding the given size.
 * @see kotlin.sequences.chunked */
fun <T> Sequence<T>.chunked(size: Int): Sequence<List<T>>

/** Splits this sequence into several lists each not exceeding the given size and applies the given transform function to an each.
 * @see kotlin.sequences.chunked */
fun <T, R> Sequence<T>.chunked(size: Int, transform: (List<T>) -> R): Sequence<R>

/** Returns a wrapper sequence that provides values of this sequence, but ensures it can be iterated only one time.
 * @see kotlin.sequences.constrainOnce */
fun <T> Sequence<T>.constrainOnce(): Sequence<T>

/** Returns true if element is found in the sequence.
 * @see kotlin.sequences.contains */
fun <T> Sequence<T>.contains(element: T): Boolean

/** Returns the number of elements in this sequence.
 * @see kotlin.sequences.count */
fun <T> Sequence<T>.count(): Int

/** Returns the number of elements matching the given predicate.
 * @see kotlin.sequences.count */
fun <T> Sequence<T>.count(predicate: (T) -> Boolean): Int

/** Returns a sequence containing only distinct elements from the given sequence.
 * @see kotlin.sequences.distinct */
fun <T> Sequence<T>.distinct(): Sequence<T>

/** Returns a sequence containing only elements from the given sequence having distinct keys returned by the given selector function.
 * @see kotlin.sequences.distinctBy */
fun <T, K> Sequence<T>.distinctBy(selector: (T) -> K): Sequence<T>

/** Returns a sequence containing all elements except first n elements.
 * @see kotlin.sequences.drop */
fun <T> Sequence<T>.drop(n: Int): Sequence<T>

/** Returns a sequence containing all elements except first elements that satisfy the given predicate.
 * @see kotlin.sequences.dropWhile */
fun <T> Sequence<T>.dropWhile(predicate: (T) -> Boolean): Sequence<T>

/** Returns an element at the given index or throws an IndexOutOfBoundsException if the index is out of bounds of this sequence.
 * @see kotlin.sequences.elementAt */
fun <T> Sequence<T>.elementAt(index: Int): T

/** Returns an element at the given index or the result of calling the defaultValue function if the index is out of bounds of this sequence.
 * @see kotlin.sequences.elementAtOrElse */
fun <T> Sequence<T>.elementAtOrElse(index: Int, defaultValue: (Int) -> T): T

/** Returns an element at the given index or null if the index is out of bounds of this sequence.
 * @see kotlin.sequences.elementAtOrNull */
fun <T> Sequence<T>.elementAtOrNull(index: Int): T?

/** Returns a sequence containing only elements matching the given predicate.
 * @see kotlin.sequences.filter */
fun <T> Sequence<T>.filter(predicate: (T) -> Boolean): Sequence<T>

/** Returns a sequence containing only elements matching the given predicate.
 * @see kotlin.sequences.filterIndexed */
fun <T> Sequence<T>.filterIndexed(predicate: (index: Int, T) -> Boolean): Sequence<T>

/** Appends all elements matching the given predicate to the given destination.
 * @see kotlin.sequences.filterIndexedTo */
fun <T, C : MutableCollection<in T>> Sequence<T>.filterIndexedTo(destination: C, predicate: (index: Int, T) -> Boolean): C

/** Returns a sequence containing all elements that are instances of specified type parameter R.
 * @see kotlin.sequences.filterIsInstance */
fun <reified R> Sequence<*>.filterIsInstance(): Sequence<R>

/** Returns a sequence containing all elements that are instances of specified class.
 * @see kotlin.sequences.filterIsInstance */
fun <R> Sequence<*>.filterIsInstance(klass: Class<R>): Sequence<R>

/** Appends all elements that are instances of specified type parameter R to the given destination.
 * @see kotlin.sequences.filterIsInstanceTo */
fun <reified R, C : MutableCollection<in R>> Sequence<*>.filterIsInstanceTo(destination: C): C

/** Appends all elements that are instances of specified class to the given destination.
 * @see kotlin.sequences.filterIsInstanceTo */
fun <C : MutableCollection<in R>, R> Sequence<*>.filterIsInstanceTo(destination: C, klass: Class<R>): C

/** Returns a sequence containing all elements not matching the given predicate.
 * @see kotlin.sequences.filterNot */
fun <T> Sequence<T>.filterNot(predicate: (T) -> Boolean): Sequence<T>

/** Returns a sequence containing all elements that are not null.
 * @see kotlin.sequences.filterNotNull */
fun <T : Any> Sequence<T?>.filterNotNull(): Sequence<T>

/** Appends all elements that are not null to the given destination.
 * @see kotlin.sequences.filterNotNullTo */
fun <C : MutableCollection<in T>, T : Any> Sequence<T?>.filterNotNullTo(destination: C): C

/** Appends all elements not matching the given predicate to the given destination.
 * @see kotlin.sequences.filterNotTo */
fun <T, C : MutableCollection<in T>> Sequence<T>.filterNotTo(destination: C, predicate: (T) -> Boolean): C

/** Appends all elements matching the given predicate to the given destination.
 * @see kotlin.sequences.filterTo */
fun <T, C : MutableCollection<in T>> Sequence<T>.filterTo(destination: C, predicate: (T) -> Boolean): C

/** Returns the first element matching the given predicate, or null if no such element was found.
 * @see kotlin.sequences.find */
fun <T> Sequence<T>.find(predicate: (T) -> Boolean): T?

/** Returns the last element matching the given predicate, or null if no such element was found.
 * @see kotlin.sequences.findLast */
fun <T> Sequence<T>.findLast(predicate: (T) -> Boolean): T?

/** Returns the first element.
 * @see kotlin.sequences.first */
fun <T> Sequence<T>.first(): T

/** Returns the first element matching the given predicate.
 * @see kotlin.sequences.first */
fun <T> Sequence<T>.first(predicate: (T) -> Boolean): T

/** Returns the first non-null value produced by transform function being applied to elements of this sequence in iteration order, or throws NoSuchElementException if no non-null value was produced.
 * @see kotlin.sequences.firstNotNullOf */
fun <T, R : Any> Sequence<T>.firstNotNullOf(transform: (T) -> R?): R

/** Returns the first non-null value produced by transform function being applied to elements of this sequence in iteration order, or null if no non-null value was produced.
 * @see kotlin.sequences.firstNotNullOfOrNull */
fun <T, R : Any> Sequence<T>.firstNotNullOfOrNull(transform: (T) -> R?): R?

/** Returns the first element, or null if the sequence is empty.
 * @see kotlin.sequences.firstOrNull */
fun <T> Sequence<T>.firstOrNull(): T?

/** Returns the first element matching the given predicate, or null if element was not found.
 * @see kotlin.sequences.firstOrNull */
fun <T> Sequence<T>.firstOrNull(predicate: (T) -> Boolean): T?

/** Returns a single sequence of all elements from results of transform function being invoked on each element of original sequence.
 * @see kotlin.sequences.flatMap */
fun <T, R> Sequence<T>.flatMap(transform: (T) -> Iterable<R>): Sequence<R>

/** Returns a single sequence of all elements from results of transform function being invoked on each element of original sequence.
 * @see kotlin.sequences.flatMap */
fun <T, R> Sequence<T>.flatMap(transform: (T) -> Sequence<R>): Sequence<R>

/** Use `Sequence<T>.flatMapIndexed(transform: (index: Int, T) -> Iterable<R>)` to obtain `Sequence<R>`.
 * @see kotlin.sequences.flatMapIndexed */
fun <T, R> Sequence<T>.flatMapIndexed(transform: (index: Int, T) -> Iterable<R>): Sequence<R>

/** Returns a single sequence of all elements yielded from results of transform function being invoked on each element and its index in the original sequence.
 * @see kotlin.sequences.flatMapIndexed */
fun <T, R> Sequence<T>.flatMapIndexed(transform: (index: Int, T) -> Sequence<R>): Sequence<R>

/** Use `Sequence<T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Iterable<R>)` to obtain `C`.
 * @see kotlin.sequences.flatMapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Sequence<T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element and its index in the original sequence, to the given destination.
 * @see kotlin.sequences.flatMapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Sequence<T>.flatMapIndexedTo(destination: C, transform: (index: Int, T) -> Sequence<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original sequence, to the given destination.
 * @see kotlin.sequences.flatMapTo */
fun <T, R, C : MutableCollection<in R>> Sequence<T>.flatMapTo(destination: C, transform: (T) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each element of original sequence, to the given destination.
 * @see kotlin.sequences.flatMapTo */
fun <T, R, C : MutableCollection<in R>> Sequence<T>.flatMapTo(destination: C, transform: (T) -> Sequence<R>): C

/** Returns a sequence of all elements from all sequences in this sequence.
 * @see kotlin.sequences.flatten */
fun <T> Sequence<Sequence<T>>.flatten(): Sequence<T>

/** Returns a sequence of all elements from all iterables in this sequence.
 * @see kotlin.sequences.flatten */
fun <T> Sequence<Iterable<T>>.flatten(): Sequence<T>

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.sequences.fold */
fun <T, R> Sequence<T>.fold(initial: R, operation: (acc: R, T) -> R): R

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each element with its index in the original sequence.
 * @see kotlin.sequences.foldIndexed */
fun <T, R> Sequence<T>.foldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): R

/** Performs the given action on each element.
 * @see kotlin.sequences.forEach */
fun <T> Sequence<T>.forEach(action: (T) -> Unit): Unit

/** Performs the given action on each element, providing sequential index with the element.
 * @see kotlin.sequences.forEachIndexed */
fun <T> Sequence<T>.forEachIndexed(action: (index: Int, T) -> Unit): Unit

/** Groups elements of the original sequence by the key returned by the given keySelector function applied to each element and returns a map where each group key is associated with a list of corresponding elements.
 * @see kotlin.sequences.groupBy */
fun <T, K> Sequence<T>.groupBy(keySelector: (T) -> K): Map<K, List<T>>

/** Groups values returned by the valueTransform function applied to each element of the original sequence by the key returned by the given keySelector function applied to the element and returns a map where each group key is associated with a list of corresponding values.
 * @see kotlin.sequences.groupBy */
fun <T, K, V> Sequence<T>.groupBy(keySelector: (T) -> K, valueTransform: (T) -> V): Map<K, List<V>>

/** Groups elements of the original sequence by the key returned by the given keySelector function applied to each element and puts to the destination map each group key associated with a list of corresponding elements.
 * @see kotlin.sequences.groupByTo */
fun <T, K, M : MutableMap<in K, MutableList<T>>> Sequence<T>.groupByTo(destination: M, keySelector: (T) -> K): M

/** Groups values returned by the valueTransform function applied to each element of the original sequence by the key returned by the given keySelector function applied to the element and puts to the destination map each group key associated with a list of corresponding values.
 * @see kotlin.sequences.groupByTo */
fun <T, K, V, M : MutableMap<in K, MutableList<V>>> Sequence<T>.groupByTo(destination: M, keySelector: (T) -> K, valueTransform: (T) -> V): M

/** Creates a Grouping source from a sequence to be used later with one of group-and-fold operations using the specified keySelector function to extract a key from each element.
 * @see kotlin.sequences.groupingBy */
fun <T, K> Sequence<T>.groupingBy(crossinline keySelector: (T) -> K): Grouping<T, K>

/** Returns a sequence that iterates through the elements either of this sequence or, if this sequence turns out to be empty, of the sequence returned by defaultValue function.
 * @see kotlin.sequences.ifEmpty */
fun <T> Sequence<T>.ifEmpty(defaultValue: () -> Sequence<T>): Sequence<T>

/** Returns first index of element, or -1 if the sequence does not contain element.
 * @see kotlin.sequences.indexOf */
fun <T> Sequence<T>.indexOf(element: T): Int

/** Returns index of the first element matching the given predicate, or -1 if the sequence does not contain such element.
 * @see kotlin.sequences.indexOfFirst */
fun <T> Sequence<T>.indexOfFirst(predicate: (T) -> Boolean): Int

/** Returns index of the last element matching the given predicate, or -1 if the sequence does not contain such element.
 * @see kotlin.sequences.indexOfLast */
fun <T> Sequence<T>.indexOfLast(predicate: (T) -> Boolean): Int

/** Returns true if each element in the sequence is less than or equal to the following element according to their natural sort order.
 * @see kotlin.sequences.isSorted */
fun <T : Comparable<T>> Sequence<T>.isSorted(): Boolean

/** Returns true if each element in the sequence yields a selector value that is less than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.sequences.isSortedBy */
fun <T, R : Comparable<R>> Sequence<T>.isSortedBy(selector: (T) -> R?): Boolean

/** Returns true if each element in the sequence yields a selector value that is greater than or equal to the selector value of the following element according to the natural sort order of the selector values.
 * @see kotlin.sequences.isSortedByDescending */
fun <T, R : Comparable<R>> Sequence<T>.isSortedByDescending(selector: (T) -> R?): Boolean

/** Returns true if each element in the sequence is greater than or equal to the following element according to their natural sort order.
 * @see kotlin.sequences.isSortedDescending */
fun <T : Comparable<T>> Sequence<T>.isSortedDescending(): Boolean

/** Returns true if each element in the sequence is less than or equal to the following element according to the specified comparator.
 * @see kotlin.sequences.isSortedWith */
fun <T> Sequence<T>.isSortedWith(comparator: Comparator<in T>): Boolean

/** Appends the string from all the elements separated using separator and using the given prefix and postfix if supplied.
 * @see kotlin.sequences.joinTo */
fun <T, A : Appendable> Sequence<T>.joinTo(buffer: A, separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null): A

/** Creates a string from all the elements separated using separator and using the given prefix and postfix if supplied.
 * @see kotlin.sequences.joinToString */
fun <T> Sequence<T>.joinToString(separator: CharSequence = ", ", prefix: CharSequence = "", postfix: CharSequence = "", limit: Int = -1, truncated: CharSequence = "...", transform: (T) -> CharSequence? = null): String

/** Returns the last element.
 * @see kotlin.sequences.last */
fun <T> Sequence<T>.last(): T

/** Returns the last element matching the given predicate.
 * @see kotlin.sequences.last */
fun <T> Sequence<T>.last(predicate: (T) -> Boolean): T

/** Returns last index of element, or -1 if the sequence does not contain element.
 * @see kotlin.sequences.lastIndexOf */
fun <T> Sequence<T>.lastIndexOf(element: T): Int

/** Returns the last element, or null if the sequence is empty.
 * @see kotlin.sequences.lastOrNull */
fun <T> Sequence<T>.lastOrNull(): T?

/** Returns the last element matching the given predicate, or null if no such element was found.
 * @see kotlin.sequences.lastOrNull */
fun <T> Sequence<T>.lastOrNull(predicate: (T) -> Boolean): T?

/** Returns a sequence containing the results of applying the given transform function to each element in the original sequence.
 * @see kotlin.sequences.map */
fun <T, R> Sequence<T>.map(transform: (T) -> R): Sequence<R>

/** Returns a sequence containing the results of applying the given transform function to each element and its index in the original sequence.
 * @see kotlin.sequences.mapIndexed */
fun <T, R> Sequence<T>.mapIndexed(transform: (index: Int, T) -> R): Sequence<R>

/** Returns a sequence containing only the non-null results of applying the given transform function to each element and its index in the original sequence.
 * @see kotlin.sequences.mapIndexedNotNull */
fun <T, R : Any> Sequence<T>.mapIndexedNotNull(transform: (index: Int, T) -> R?): Sequence<R>

/** Applies the given transform function to each element and its index in the original sequence and appends only the non-null results to the given destination.
 * @see kotlin.sequences.mapIndexedNotNullTo */
fun <T, R : Any, C : MutableCollection<in R>> Sequence<T>.mapIndexedNotNullTo(destination: C, transform: (index: Int, T) -> R?): C

/** Applies the given transform function to each element and its index in the original sequence and appends the results to the given destination.
 * @see kotlin.sequences.mapIndexedTo */
fun <T, R, C : MutableCollection<in R>> Sequence<T>.mapIndexedTo(destination: C, transform: (index: Int, T) -> R): C

/** Returns a sequence containing only the non-null results of applying the given transform function to each element in the original sequence.
 * @see kotlin.sequences.mapNotNull */
fun <T, R : Any> Sequence<T>.mapNotNull(transform: (T) -> R?): Sequence<R>

/** Applies the given transform function to each element in the original sequence and appends only the non-null results to the given destination.
 * @see kotlin.sequences.mapNotNullTo */
fun <T, R : Any, C : MutableCollection<in R>> Sequence<T>.mapNotNullTo(destination: C, transform: (T) -> R?): C

/** Applies the given transform function to each element of the original sequence and appends the results to the given destination.
 * @see kotlin.sequences.mapTo */
fun <T, R, C : MutableCollection<in R>> Sequence<T>.mapTo(destination: C, transform: (T) -> R): C

/** Use `Sequence<Double>.max()` to obtain `Double`.
 * @see kotlin.sequences.max */
fun Sequence<Double>.max(): Double

/** Returns the largest element.
 * @see kotlin.sequences.max */
fun Sequence<Float>.max(): Float

/** Returns the largest element.
 * @see kotlin.sequences.max */
fun <T : Comparable<T>> Sequence<T>.max(): T

/** Use `Sequence<Double>.max()` to obtain `Double?`.
 * @see kotlin.sequences.max */
fun Sequence<Double>.max(): Double?

/** Warning since 1.4
 * @see kotlin.sequences.max */
fun Sequence<Float>.max(): Float?

/** Warning since 1.4
 * @see kotlin.sequences.max */
fun <T : Comparable<T>> Sequence<T>.max(): T?

/** Returns the first element yielding the largest value of the given selector function.
 * @see kotlin.sequences.maxBy */
fun <T, R : Comparable<R>> Sequence<T>.maxBy(selector: (T) -> R): T

/** Warning since 1.4
 * @see kotlin.sequences.maxBy */
fun <T, R : Comparable<R>> Sequence<T>.maxBy(selector: (T) -> R): T?

/** Returns the first element yielding the largest value of the given selector function or null if there are no elements.
 * @see kotlin.sequences.maxByOrNull */
fun <T, R : Comparable<R>> Sequence<T>.maxByOrNull(selector: (T) -> R): T?

/** Use `Sequence<T>.maxOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.sequences.maxOf */
fun <T> Sequence<T>.maxOf(selector: (T) -> Double): Double

/** Returns the largest value among all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.maxOf */
fun <T> Sequence<T>.maxOf(selector: (T) -> Float): Float

/** Returns the largest value among all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.maxOf */
fun <T, R : Comparable<R>> Sequence<T>.maxOf(selector: (T) -> R): R

/** Use `Sequence<T>.maxOfOrNull(selector: (T) -> Double)` to obtain `Double?`.
 * @see kotlin.sequences.maxOfOrNull */
fun <T> Sequence<T>.maxOfOrNull(selector: (T) -> Double): Double?

/** Returns the largest value among all values produced by selector function applied to each element in the sequence or null if the sequence is empty.
 * @see kotlin.sequences.maxOfOrNull */
fun <T> Sequence<T>.maxOfOrNull(selector: (T) -> Float): Float?

/** Returns the largest value among all values produced by selector function applied to each element in the sequence or null if the sequence is empty.
 * @see kotlin.sequences.maxOfOrNull */
fun <T, R : Comparable<R>> Sequence<T>.maxOfOrNull(selector: (T) -> R): R?

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.maxOfWith */
fun <T, R> Sequence<T>.maxOfWith(comparator: Comparator<in R>, selector: (T) -> R): R

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each element in the sequence or null if the sequence is empty.
 * @see kotlin.sequences.maxOfWithOrNull */
fun <T, R> Sequence<T>.maxOfWithOrNull(comparator: Comparator<in R>, selector: (T) -> R): R?

/** Use `Sequence<Double>.maxOrNull()` to obtain `Double?`.
 * @see kotlin.sequences.maxOrNull */
fun Sequence<Double>.maxOrNull(): Double?

/** Returns the largest element or null if the sequence is empty.
 * @see kotlin.sequences.maxOrNull */
fun Sequence<Float>.maxOrNull(): Float?

/** Returns the largest element or null if the sequence is empty.
 * @see kotlin.sequences.maxOrNull */
fun <T : Comparable<T>> Sequence<T>.maxOrNull(): T?

/** Returns the first element having the largest value according to the provided comparator.
 * @see kotlin.sequences.maxWith */
fun <T> Sequence<T>.maxWith(comparator: Comparator<in T>): T

/** Warning since 1.4
 * @see kotlin.sequences.maxWith */
fun <T> Sequence<T>.maxWith(comparator: Comparator<in T>): T?

/** Returns the first element having the largest value according to the provided comparator or null if there are no elements.
 * @see kotlin.sequences.maxWithOrNull */
fun <T> Sequence<T>.maxWithOrNull(comparator: Comparator<in T>): T?

/** Use `Sequence<Double>.min()` to obtain `Double`.
 * @see kotlin.sequences.min */
fun Sequence<Double>.min(): Double

/** Returns the smallest element.
 * @see kotlin.sequences.min */
fun Sequence<Float>.min(): Float

/** Returns the smallest element.
 * @see kotlin.sequences.min */
fun <T : Comparable<T>> Sequence<T>.min(): T

/** Use `Sequence<Double>.min()` to obtain `Double?`.
 * @see kotlin.sequences.min */
fun Sequence<Double>.min(): Double?

/** Warning since 1.4
 * @see kotlin.sequences.min */
fun Sequence<Float>.min(): Float?

/** Warning since 1.4
 * @see kotlin.sequences.min */
fun <T : Comparable<T>> Sequence<T>.min(): T?

/** Returns the first element yielding the smallest value of the given selector function.
 * @see kotlin.sequences.minBy */
fun <T, R : Comparable<R>> Sequence<T>.minBy(selector: (T) -> R): T

/** Warning since 1.4
 * @see kotlin.sequences.minBy */
fun <T, R : Comparable<R>> Sequence<T>.minBy(selector: (T) -> R): T?

/** Returns the first element yielding the smallest value of the given selector function or null if there are no elements.
 * @see kotlin.sequences.minByOrNull */
fun <T, R : Comparable<R>> Sequence<T>.minByOrNull(selector: (T) -> R): T?

/** Use `Sequence<T>.minOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.sequences.minOf */
fun <T> Sequence<T>.minOf(selector: (T) -> Double): Double

/** Returns the smallest value among all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.minOf */
fun <T> Sequence<T>.minOf(selector: (T) -> Float): Float

/** Returns the smallest value among all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.minOf */
fun <T, R : Comparable<R>> Sequence<T>.minOf(selector: (T) -> R): R

/** Use `Sequence<T>.minOfOrNull(selector: (T) -> Double)` to obtain `Double?`.
 * @see kotlin.sequences.minOfOrNull */
fun <T> Sequence<T>.minOfOrNull(selector: (T) -> Double): Double?

/** Returns the smallest value among all values produced by selector function applied to each element in the sequence or null if the sequence is empty.
 * @see kotlin.sequences.minOfOrNull */
fun <T> Sequence<T>.minOfOrNull(selector: (T) -> Float): Float?

/** Returns the smallest value among all values produced by selector function applied to each element in the sequence or null if the sequence is empty.
 * @see kotlin.sequences.minOfOrNull */
fun <T, R : Comparable<R>> Sequence<T>.minOfOrNull(selector: (T) -> R): R?

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.minOfWith */
fun <T, R> Sequence<T>.minOfWith(comparator: Comparator<in R>, selector: (T) -> R): R

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each element in the sequence or null if the sequence is empty.
 * @see kotlin.sequences.minOfWithOrNull */
fun <T, R> Sequence<T>.minOfWithOrNull(comparator: Comparator<in R>, selector: (T) -> R): R?

/** Use `Sequence<Double>.minOrNull()` to obtain `Double?`.
 * @see kotlin.sequences.minOrNull */
fun Sequence<Double>.minOrNull(): Double?

/** Returns the smallest element or null if the sequence is empty.
 * @see kotlin.sequences.minOrNull */
fun Sequence<Float>.minOrNull(): Float?

/** Returns the smallest element or null if the sequence is empty.
 * @see kotlin.sequences.minOrNull */
fun <T : Comparable<T>> Sequence<T>.minOrNull(): T?

/** Returns a sequence containing all elements of the original sequence without the first occurrence of the given element.
 * @see kotlin.sequences.minus */
fun <T> Sequence<T>.minus(element: T): Sequence<T>

/** Returns a sequence containing all elements of original sequence except the elements contained in the given elements array.
 * @see kotlin.sequences.minus */
fun <T> Sequence<T>.minus(elements: Array<out T>): Sequence<T>

/** Returns a sequence containing all elements of original sequence except the elements contained in the given elements collection.
 * @see kotlin.sequences.minus */
fun <T> Sequence<T>.minus(elements: Iterable<T>): Sequence<T>

/** Returns a sequence containing all elements of original sequence except the elements contained in the given elements sequence.
 * @see kotlin.sequences.minus */
fun <T> Sequence<T>.minus(elements: Sequence<T>): Sequence<T>

/** Returns a sequence containing all elements of the original sequence without the first occurrence of the given element.
 * @see kotlin.sequences.minusElement */
fun <T> Sequence<T>.minusElement(element: T): Sequence<T>

/** Returns the first element having the smallest value according to the provided comparator.
 * @see kotlin.sequences.minWith */
fun <T> Sequence<T>.minWith(comparator: Comparator<in T>): T

/** Warning since 1.4
 * @see kotlin.sequences.minWith */
fun <T> Sequence<T>.minWith(comparator: Comparator<in T>): T?

/** Returns the first element having the smallest value according to the provided comparator or null if there are no elements.
 * @see kotlin.sequences.minWithOrNull */
fun <T> Sequence<T>.minWithOrNull(comparator: Comparator<in T>): T?

/** Returns true if the sequence has no elements.
 * @see kotlin.sequences.none */
fun <T> Sequence<T>.none(): Boolean

/** Returns true if no elements match the given predicate.
 * @see kotlin.sequences.none */
fun <T> Sequence<T>.none(predicate: (T) -> Boolean): Boolean

/** Returns a sequence which performs the given action on each element of the original sequence as they pass through it.
 * @see kotlin.sequences.onEach */
fun <T> Sequence<T>.onEach(action: (T) -> Unit): Sequence<T>

/** Returns a sequence which performs the given action on each element of the original sequence as they pass through it.
 * @see kotlin.sequences.onEachIndexed */
fun <T> Sequence<T>.onEachIndexed(action: (index: Int, T) -> Unit): Sequence<T>

/** Returns this sequence if it's not null and the empty sequence otherwise.
 * @see kotlin.sequences.orEmpty */
fun <T> Sequence<T>?.orEmpty(): Sequence<T>

/** Splits the original sequence into a pair of lists, where first list contains elements for which predicate yielded true, while second list contains elements for which predicate yielded false.
 * @see kotlin.sequences.partition */
fun <T> Sequence<T>.partition(predicate: (T) -> Boolean): Pair<List<T>, List<T>>

/** Returns a sequence containing all elements of the original sequence and then the given element.
 * @see kotlin.sequences.plus */
fun <T> Sequence<T>.plus(element: T): Sequence<T>

/** Returns a sequence containing all elements of original sequence and then all elements of the given elements array.
 * @see kotlin.sequences.plus */
fun <T> Sequence<T>.plus(elements: Array<out T>): Sequence<T>

/** Returns a sequence containing all elements of original sequence and then all elements of the given elements collection.
 * @see kotlin.sequences.plus */
fun <T> Sequence<T>.plus(elements: Iterable<T>): Sequence<T>

/** Returns a sequence containing all elements of original sequence and then all elements of the given elements sequence.
 * @see kotlin.sequences.plus */
fun <T> Sequence<T>.plus(elements: Sequence<T>): Sequence<T>

/** Returns a sequence containing all elements of the original sequence and then the given element.
 * @see kotlin.sequences.plusElement */
fun <T> Sequence<T>.plusElement(element: T): Sequence<T>

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.sequences.reduce */
fun <S, T : S> Sequence<T>.reduce(operation: (acc: S, T) -> S): S

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original sequence.
 * @see kotlin.sequences.reduceIndexed */
fun <S, T : S> Sequence<T>.reduceIndexed(operation: (index: Int, acc: S, T) -> S): S

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element with its index in the original sequence.
 * @see kotlin.sequences.reduceIndexedOrNull */
fun <S, T : S> Sequence<T>.reduceIndexedOrNull(operation: (index: Int, acc: S, T) -> S): S?

/** Accumulates value starting with the first element and applying operation from left to right to current accumulator value and each element.
 * @see kotlin.sequences.reduceOrNull */
fun <S, T : S> Sequence<T>.reduceOrNull(operation: (acc: S, T) -> S): S?

/** Returns an original collection containing all the non-null elements, throwing an IllegalArgumentException if there are any null elements.
 * @see kotlin.sequences.requireNoNulls */
fun <T : Any> Sequence<T?>.requireNoNulls(): Sequence<T>

/** Returns a sequence containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with initial value.
 * @see kotlin.sequences.runningFold */
fun <T, R> Sequence<T>.runningFold(initial: R, operation: (acc: R, T) -> R): Sequence<R>

/** Returns a sequence containing successive accumulation values generated by applying operation from left to right to each element, its index in the original sequence and current accumulator value that starts with initial value.
 * @see kotlin.sequences.runningFoldIndexed */
fun <T, R> Sequence<T>.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): Sequence<R>

/** Returns a sequence containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with the first element of this sequence.
 * @see kotlin.sequences.runningReduce */
fun <S, T : S> Sequence<T>.runningReduce(operation: (acc: S, T) -> S): Sequence<S>

/** Returns a sequence containing successive accumulation values generated by applying operation from left to right to each element, its index in the original sequence and current accumulator value that starts with the first element of this sequence.
 * @see kotlin.sequences.runningReduceIndexed */
fun <S, T : S> Sequence<T>.runningReduceIndexed(operation: (index: Int, acc: S, T) -> S): Sequence<S>

/** Returns a sequence containing successive accumulation values generated by applying operation from left to right to each element and current accumulator value that starts with initial value.
 * @see kotlin.sequences.scan */
fun <T, R> Sequence<T>.scan(initial: R, operation: (acc: R, T) -> R): Sequence<R>

/** Returns a sequence containing successive accumulation values generated by applying operation from left to right to each element, its index in the original sequence and current accumulator value that starts with initial value.
 * @see kotlin.sequences.scanIndexed */
fun <T, R> Sequence<T>.scanIndexed(initial: R, operation: (index: Int, acc: R, T) -> R): Sequence<R>

/** A sequence that returns values through its iterator. The values are evaluated lazily, and the sequence is potentially infinite. */
interface Sequence<out T> {
}

/** Returns an Iterator that returns the values from the sequence. */
fun Sequence.iterator(): Iterator<T>

/** Creates an empty Sequence. */
fun <T> Sequence.of(): Sequence<T>

/** Creates a Sequence that contains a single given element. */
fun <T> Sequence.of(element: T): Sequence<T>

/** Creates a sequence that returns the specified values. */
fun <T> Sequence.of(vararg elements: T): Sequence<T>

/** Returns a sequence that yields elements of this sequence randomly shuffled.
 * @see kotlin.sequences.shuffled */
fun <T> Sequence<T>.shuffled(): Sequence<T>

/** Returns a sequence that yields elements of this sequence randomly shuffled using the specified random instance as the source of randomness.
 * @see kotlin.sequences.shuffled */
fun <T> Sequence<T>.shuffled(random: Random): Sequence<T>

/** Returns the single element, or throws an exception if the sequence is empty or has more than one element.
 * @see kotlin.sequences.single */
fun <T> Sequence<T>.single(): T

/** Returns the single element matching the given predicate, or throws exception if there is no or more than one matching element.
 * @see kotlin.sequences.single */
fun <T> Sequence<T>.single(predicate: (T) -> Boolean): T

/** Returns single element, or null if the sequence is empty or has more than one element.
 * @see kotlin.sequences.singleOrNull */
fun <T> Sequence<T>.singleOrNull(): T?

/** Returns the single element matching the given predicate, or null if element was not found or more than one element was found.
 * @see kotlin.sequences.singleOrNull */
fun <T> Sequence<T>.singleOrNull(predicate: (T) -> Boolean): T?

/** Returns a sequence that yields elements of this sequence sorted according to their natural sort order.
 * @see kotlin.sequences.sorted */
fun <T : Comparable<T>> Sequence<T>.sorted(): Sequence<T>

/** Returns a sequence that yields elements of this sequence sorted according to natural sort order of the value returned by specified selector function.
 * @see kotlin.sequences.sortedBy */
fun <T, R : Comparable<R>> Sequence<T>.sortedBy(crossinline selector: (T) -> R?): Sequence<T>

/** Returns a sequence that yields elements of this sequence sorted descending according to natural sort order of the value returned by specified selector function.
 * @see kotlin.sequences.sortedByDescending */
fun <T, R : Comparable<R>> Sequence<T>.sortedByDescending(crossinline selector: (T) -> R?): Sequence<T>

/** Returns a sequence that yields elements of this sequence sorted descending according to their natural sort order.
 * @see kotlin.sequences.sortedDescending */
fun <T : Comparable<T>> Sequence<T>.sortedDescending(): Sequence<T>

/** Returns a sequence that yields elements of this sequence sorted according to the specified comparator.
 * @see kotlin.sequences.sortedWith */
fun <T> Sequence<T>.sortedWith(comparator: Comparator<in T>): Sequence<T>

/** Use `Sequence<Byte>.sum()` to obtain `Int`.
 * @see kotlin.sequences.sum */
fun Sequence<Byte>.sum(): Int

/** Use `Sequence<Short>.sum()` to obtain `Int`.
 * @see kotlin.sequences.sum */
fun Sequence<Short>.sum(): Int

/** Use `Sequence<Int>.sum()` to obtain `Int`.
 * @see kotlin.sequences.sum */
fun Sequence<Int>.sum(): Int

/** Use `Sequence<Long>.sum()` to obtain `Long`.
 * @see kotlin.sequences.sum */
fun Sequence<Long>.sum(): Long

/** Use `Sequence<Float>.sum()` to obtain `Float`.
 * @see kotlin.sequences.sum */
fun Sequence<Float>.sum(): Float

/** Returns the sum of all elements in the sequence.
 * @see kotlin.sequences.sum */
fun Sequence<Double>.sum(): Double

/** Use `Sequence<UInt>.sum()` to obtain `UInt`.
 * @see kotlin.sequences.sum */
fun Sequence<UInt>.sum(): UInt

/** Use `Sequence<ULong>.sum()` to obtain `ULong`.
 * @see kotlin.sequences.sum */
fun Sequence<ULong>.sum(): ULong

/** Use `Sequence<UByte>.sum()` to obtain `UInt`.
 * @see kotlin.sequences.sum */
fun Sequence<UByte>.sum(): UInt

/** Returns the sum of all elements in the sequence.
 * @see kotlin.sequences.sum */
fun Sequence<UShort>.sum(): UInt

/** Warning since 1.5
 * @see kotlin.sequences.sumBy */
fun <T> Sequence<T>.sumBy(selector: (T) -> Int): Int

/** Warning since 1.5
 * @see kotlin.sequences.sumByDouble */
fun <T> Sequence<T>.sumByDouble(selector: (T) -> Double): Double

/** Use `Sequence<T>.sumOf(selector: (T) -> Double)` to obtain `Double`.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> Double): Double

/** Use `Sequence<T>.sumOf(selector: (T) -> Int)` to obtain `Int`.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> Int): Int

/** Returns the sum of all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> Long): Long

/** Use `Sequence<T>.sumOf(selector: (T) -> UInt)` to obtain `UInt`.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> UInt): UInt

/** Returns the sum of all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> ULong): ULong

/** Use `Sequence<T>.sumOf(selector: (T) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> BigDecimal): BigDecimal

/** Returns the sum of all values produced by selector function applied to each element in the sequence.
 * @see kotlin.sequences.sumOf */
fun <T> Sequence<T>.sumOf(selector: (T) -> BigInteger): BigInteger

/** Returns a sequence containing first n elements.
 * @see kotlin.sequences.take */
fun <T> Sequence<T>.take(n: Int): Sequence<T>

/** Returns a sequence containing first elements satisfying the given predicate.
 * @see kotlin.sequences.takeWhile */
fun <T> Sequence<T>.takeWhile(predicate: (T) -> Boolean): Sequence<T>

/** Appends all elements to the given destination collection.
 * @see kotlin.sequences.toCollection */
fun <T, C : MutableCollection<in T>> Sequence<T>.toCollection(destination: C): C

/** Returns a new HashSet of all elements.
 * @see kotlin.sequences.toHashSet */
fun <T> Sequence<T>.toHashSet(): HashSet<T>

/** Returns a List containing all elements.
 * @see kotlin.sequences.toList */
fun <T> Sequence<T>.toList(): List<T>

/** Returns a new MutableList filled with all elements of this sequence.
 * @see kotlin.sequences.toMutableList */
fun <T> Sequence<T>.toMutableList(): MutableList<T>

/** Returns a new MutableSet containing all distinct elements from the given sequence.
 * @see kotlin.sequences.toMutableSet */
fun <T> Sequence<T>.toMutableSet(): MutableSet<T>

/** Returns a Set of all elements.
 * @see kotlin.sequences.toSet */
fun <T> Sequence<T>.toSet(): Set<T>

/** Returns a new SortedSet of all elements.
 * @see kotlin.sequences.toSortedSet */
fun <T : Comparable<T>> Sequence<T>.toSortedSet(): SortedSet<T>

/** Returns a new SortedSet of all elements.
 * @see kotlin.sequences.toSortedSet */
fun <T> Sequence<T>.toSortedSet(comparator: Comparator<in T>): SortedSet<T>

/** Returns a pair of lists, where first list is built from the first values of each pair from this sequence, second list is built from the second values of each pair from this sequence.
 * @see kotlin.sequences.unzip */
fun <T, R> Sequence<Pair<T, R>>.unzip(): Pair<List<T>, List<R>>

/** Returns a sequence of snapshots of the window of the given size sliding along this sequence with the given step, where each snapshot is a list.
 * @see kotlin.sequences.windowed */
fun <T> Sequence<T>.windowed(size: Int, step: Int = 1, partialWindows: Boolean = false): Sequence<List<T>>

/** Returns a sequence of results of applying the given transform function to an each list representing a view over the window of the given size sliding along this sequence with the given step.
 * @see kotlin.sequences.windowed */
fun <T, R> Sequence<T>.windowed(size: Int, step: Int = 1, partialWindows: Boolean = false, transform: (List<T>) -> R): Sequence<R>

/** Returns a sequence that wraps each element of the original sequence into an IndexedValue containing the index of that element and the element itself.
 * @see kotlin.sequences.withIndex */
fun <T> Sequence<T>.withIndex(): Sequence<IndexedValue<T>>

/** Returns a sequence of values built from the elements of this sequence and the other sequence with the same index. The resulting sequence ends as soon as the shortest input sequence ends.
 * @see kotlin.sequences.zip */
fun <T, R> Sequence<T>.zip(other: Sequence<R>): Sequence<Pair<T, R>>

/** Returns a sequence of values built from the elements of this sequence and the other sequence with the same index using the provided transform function applied to each pair of elements. The resulting sequence ends as soon as the shortest input sequence ends.
 * @see kotlin.sequences.zip */
fun <T, R, V> Sequence<T>.zip(other: Sequence<R>, transform: (a: T, b: R) -> V): Sequence<V>

/** Returns a sequence of pairs of each two adjacent elements in this sequence.
 * @see kotlin.sequences.zipWithNext */
fun <T> Sequence<T>.zipWithNext(): Sequence<Pair<T, T>>

/** Returns a sequence containing the results of applying the given transform function to an each pair of two adjacent elements in this sequence.
 * @see kotlin.sequences.zipWithNext */
fun <T, R> Sequence<T>.zipWithNext(transform: (a: T, b: T) -> R): Sequence<R>
