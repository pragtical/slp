package kotlin.text

/** Returns true if all characters match the given predicate.
 * @see kotlin.text.all */
fun CharSequence.all(predicate: (Char) -> Boolean): Boolean

/** Returns true if char sequence has at least one character.
 * @see kotlin.text.any */
fun CharSequence.any(): Boolean

/** Returns true if at least one character matches the given predicate.
 * @see kotlin.text.any */
fun CharSequence.any(predicate: (Char) -> Boolean): Boolean

/** Creates an Iterable instance that wraps the original char sequence returning its characters when being iterated.
 * @see kotlin.text.asIterable */
fun CharSequence.asIterable(): Iterable<Char>

/** Creates a Sequence instance that wraps the original char sequence returning its characters when being iterated.
 * @see kotlin.text.asSequence */
fun CharSequence.asSequence(): Sequence<Char>

/** Returns a Map containing key-value pairs provided by transform function applied to characters of the given char sequence.
 * @see kotlin.text.associate */
fun <K, V> CharSequence.associate(transform: (Char) -> Pair<K, V>): Map<K, V>

/** Returns a Map containing the characters from the given char sequence indexed by the key returned from keySelector function applied to each character.
 * @see kotlin.text.associateBy */
fun <K> CharSequence.associateBy(keySelector: (Char) -> K): Map<K, Char>

/** Returns a Map containing the values provided by valueTransform and indexed by keySelector functions applied to characters of the given char sequence.
 * @see kotlin.text.associateBy */
fun <K, V> CharSequence.associateBy(keySelector: (Char) -> K, valueTransform: (Char) -> V): Map<K, V>

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function applied to each character of the given char sequence and value is the character itself.
 * @see kotlin.text.associateByTo */
fun <K, M : MutableMap<in K, in Char>> CharSequence.associateByTo(destination: M, keySelector: (Char) -> K): M

/** Populates and returns the destination mutable map with key-value pairs, where key is provided by the keySelector function and and value is provided by the valueTransform function applied to characters of the given char sequence.
 * @see kotlin.text.associateByTo */
fun <K, V, M : MutableMap<in K, in V>> CharSequence.associateByTo(destination: M, keySelector: (Char) -> K, valueTransform: (Char) -> V): M

/** Populates and returns the destination mutable map with key-value pairs provided by transform function applied to each character of the given char sequence.
 * @see kotlin.text.associateTo */
fun <K, V, M : MutableMap<in K, in V>> CharSequence.associateTo(destination: M, transform: (Char) -> Pair<K, V>): M

/** Returns a Map where keys are characters from the given char sequence and values are produced by the valueSelector function applied to each character.
 * @see kotlin.text.associateWith */
fun <V> CharSequence.associateWith(valueSelector: (Char) -> V): Map<Char, V>

/** Populates and returns the destination mutable map with key-value pairs for each character of the given char sequence, where key is the character itself and value is provided by the valueSelector function applied to that key.
 * @see kotlin.text.associateWithTo */
fun <V, M : MutableMap<in Char, in V>> CharSequence.associateWithTo(destination: M, valueSelector: (Char) -> V): M

/** Splits this char sequence into a list of strings each not exceeding the given size.
 * @see kotlin.text.chunked */
fun CharSequence.chunked(size: Int): List<String>

/** Splits this char sequence into several char sequences each not exceeding the given size and applies the given transform function to an each.
 * @see kotlin.text.chunked */
fun <R> CharSequence.chunked(size: Int, transform: (CharSequence) -> R): List<R>

/** Splits this char sequence into a sequence of strings each not exceeding the given size.
 * @see kotlin.text.chunkedSequence */
fun CharSequence.chunkedSequence(size: Int): Sequence<String>

/** Splits this char sequence into several char sequences each not exceeding the given size and applies the given transform function to an each.
 * @see kotlin.text.chunkedSequence */
fun <R> CharSequence.chunkedSequence(size: Int, transform: (CharSequence) -> R): Sequence<R>

/** Returns the longest string prefix such that this char sequence and other char sequence both start with this prefix, taking care not to split surrogate pairs. If this and other have no common prefix, returns the empty string.
 * @see kotlin.text.commonPrefixWith */
fun CharSequence.commonPrefixWith(other: CharSequence, ignoreCase: Boolean = false): String

/** Returns the longest string suffix such that this char sequence and other char sequence both end with this suffix, taking care not to split surrogate pairs. If this and other have no common suffix, returns the empty string.
 * @see kotlin.text.commonSuffixWith */
fun CharSequence.commonSuffixWith(other: CharSequence, ignoreCase: Boolean = false): String

/** Returns true if this char sequence contains the specified other sequence of characters as a substring.
 * @see kotlin.text.contains */
fun CharSequence.contains(other: CharSequence, ignoreCase: Boolean = false): Boolean

/** Returns true if this char sequence contains the specified character char.
 * @see kotlin.text.contains */
fun CharSequence.contains(char: Char, ignoreCase: Boolean = false): Boolean

/** Returns true if this char sequence contains at least one match of the specified regular expression regex.
 * @see kotlin.text.contains */
fun CharSequence.contains(regex: Regex): Boolean

/** Returns true if the contents of this char sequence are equal to the contents of the specified other, i.e. both char sequences contain the same number of the same characters in the same order.
 * @see kotlin.text.contentEquals */
fun CharSequence?.contentEquals(other: CharSequence?): Boolean

/** Returns true if the contents of this char sequence are equal to the contents of the specified other, optionally ignoring case difference.
 * @see kotlin.text.contentEquals */
fun CharSequence?.contentEquals(other: CharSequence?, ignoreCase: Boolean): Boolean

/** Returns the length of this char sequence.
 * @see kotlin.text.count */
fun CharSequence.count(): Int

/** Returns the number of characters matching the given predicate.
 * @see kotlin.text.count */
fun CharSequence.count(predicate: (Char) -> Boolean): Int

/** Returns a subsequence of this char sequence with the first n characters removed.
 * @see kotlin.text.drop */
fun CharSequence.drop(n: Int): CharSequence

/** Returns a subsequence of this char sequence with the last n characters removed.
 * @see kotlin.text.dropLast */
fun CharSequence.dropLast(n: Int): CharSequence

/** Returns a subsequence of this char sequence containing all characters except last characters that satisfy the given predicate.
 * @see kotlin.text.dropLastWhile */
fun CharSequence.dropLastWhile(predicate: (Char) -> Boolean): CharSequence

/** Returns a subsequence of this char sequence containing all characters except first characters that satisfy the given predicate.
 * @see kotlin.text.dropWhile */
fun CharSequence.dropWhile(predicate: (Char) -> Boolean): CharSequence

/** Returns a character at the given index or throws an IndexOutOfBoundsException if the index is out of bounds of this char sequence.
 * @see kotlin.text.elementAt */
fun CharSequence.elementAt(index: Int): Char

/** Returns a character at the given index or the result of calling the defaultValue function if the index is out of bounds of this char sequence.
 * @see kotlin.text.elementAtOrElse */
fun CharSequence.elementAtOrElse(index: Int, defaultValue: (Int) -> Char): Char

/** Returns a character at the given index or null if the index is out of bounds of this char sequence.
 * @see kotlin.text.elementAtOrNull */
fun CharSequence.elementAtOrNull(index: Int): Char?

/** Returns true if this char sequence ends with the specified character.
 * @see kotlin.text.endsWith */
fun CharSequence.endsWith(char: Char, ignoreCase: Boolean = false): Boolean

/** Returns true if this char sequence ends with the specified suffix.
 * @see kotlin.text.endsWith */
fun CharSequence.endsWith(suffix: CharSequence, ignoreCase: Boolean = false): Boolean

/** Returns a char sequence containing only those characters from the original char sequence that match the given predicate.
 * @see kotlin.text.filter */
fun CharSequence.filter(predicate: (Char) -> Boolean): CharSequence

/** Returns a char sequence containing only those characters from the original char sequence that match the given predicate.
 * @see kotlin.text.filterIndexed */
fun CharSequence.filterIndexed(predicate: (index: Int, Char) -> Boolean): CharSequence

/** Appends all characters matching the given predicate to the given destination.
 * @see kotlin.text.filterIndexedTo */
fun <C : Appendable> CharSequence.filterIndexedTo(destination: C, predicate: (index: Int, Char) -> Boolean): C

/** Returns a char sequence containing only those characters from the original char sequence that do not match the given predicate.
 * @see kotlin.text.filterNot */
fun CharSequence.filterNot(predicate: (Char) -> Boolean): CharSequence

/** Appends all characters not matching the given predicate to the given destination.
 * @see kotlin.text.filterNotTo */
fun <C : Appendable> CharSequence.filterNotTo(destination: C, predicate: (Char) -> Boolean): C

/** Appends all characters matching the given predicate to the given destination.
 * @see kotlin.text.filterTo */
fun <C : Appendable> CharSequence.filterTo(destination: C, predicate: (Char) -> Boolean): C

/** Returns the first character matching the given predicate, or null if no such character was found.
 * @see kotlin.text.find */
fun CharSequence.find(predicate: (Char) -> Boolean): Char?

/** Finds the first occurrence of any of the specified strings in this char sequence, starting from the specified startIndex and optionally ignoring the case.
 * @see kotlin.text.findAnyOf */
fun CharSequence.findAnyOf(strings: Collection<String>, startIndex: Int = 0, ignoreCase: Boolean = false): Pair<Int, String>?

/** Returns the last character matching the given predicate, or null if no such character was found.
 * @see kotlin.text.findLast */
fun CharSequence.findLast(predicate: (Char) -> Boolean): Char?

/** Finds the last occurrence of any of the specified strings in this char sequence, starting from the specified startIndex and optionally ignoring the case.
 * @see kotlin.text.findLastAnyOf */
fun CharSequence.findLastAnyOf(strings: Collection<String>, startIndex: Int = lastIndex, ignoreCase: Boolean = false): Pair<Int, String>?

/** Returns the first character.
 * @see kotlin.text.first */
fun CharSequence.first(): Char

/** Returns the first character matching the given predicate.
 * @see kotlin.text.first */
fun CharSequence.first(predicate: (Char) -> Boolean): Char

/** Returns the first non-null value produced by transform function being applied to characters of this char sequence in iteration order, or throws NoSuchElementException if no non-null value was produced.
 * @see kotlin.text.firstNotNullOf */
fun <R : Any> CharSequence.firstNotNullOf(transform: (Char) -> R?): R

/** Returns the first non-null value produced by transform function being applied to characters of this char sequence in iteration order, or null if no non-null value was produced.
 * @see kotlin.text.firstNotNullOfOrNull */
fun <R : Any> CharSequence.firstNotNullOfOrNull(transform: (Char) -> R?): R?

/** Returns the first character, or null if the char sequence is empty.
 * @see kotlin.text.firstOrNull */
fun CharSequence.firstOrNull(): Char?

/** Returns the first character matching the given predicate, or null if character was not found.
 * @see kotlin.text.firstOrNull */
fun CharSequence.firstOrNull(predicate: (Char) -> Boolean): Char?

/** Returns a single list of all elements yielded from results of transform function being invoked on each character of original char sequence.
 * @see kotlin.text.flatMap */
fun <R> CharSequence.flatMap(transform: (Char) -> Iterable<R>): List<R>

/** Returns a single list of all elements yielded from results of transform function being invoked on each character and its index in the original char sequence.
 * @see kotlin.text.flatMapIndexed */
fun <R> CharSequence.flatMapIndexed(transform: (index: Int, Char) -> Iterable<R>): List<R>

/** Appends all elements yielded from results of transform function being invoked on each character and its index in the original char sequence, to the given destination.
 * @see kotlin.text.flatMapIndexedTo */
fun <R, C : MutableCollection<in R>> CharSequence.flatMapIndexedTo(destination: C, transform: (index: Int, Char) -> Iterable<R>): C

/** Appends all elements yielded from results of transform function being invoked on each character of original char sequence, to the given destination.
 * @see kotlin.text.flatMapTo */
fun <R, C : MutableCollection<in R>> CharSequence.flatMapTo(destination: C, transform: (Char) -> Iterable<R>): C

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each character.
 * @see kotlin.text.fold */
fun <R> CharSequence.fold(initial: R, operation: (acc: R, Char) -> R): R

/** Accumulates value starting with initial value and applying operation from left to right to current accumulator value and each character with its index in the original char sequence.
 * @see kotlin.text.foldIndexed */
fun <R> CharSequence.foldIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each character and current accumulator value.
 * @see kotlin.text.foldRight */
fun <R> CharSequence.foldRight(initial: R, operation: (Char, acc: R) -> R): R

/** Accumulates value starting with initial value and applying operation from right to left to each character with its index in the original char sequence and current accumulator value.
 * @see kotlin.text.foldRightIndexed */
fun <R> CharSequence.foldRightIndexed(initial: R, operation: (index: Int, Char, acc: R) -> R): R

/** Performs the given action on each character.
 * @see kotlin.text.forEach */
fun CharSequence.forEach(action: (Char) -> Unit): Unit

/** Performs the given action on each character, providing sequential index with the character.
 * @see kotlin.text.forEachIndexed */
fun CharSequence.forEachIndexed(action: (index: Int, Char) -> Unit): Unit

/** Returns a character at the given index or the result of calling the defaultValue function if the index is out of bounds of this char sequence.
 * @see kotlin.text.getOrElse */
fun CharSequence.getOrElse(index: Int, defaultValue: (Int) -> Char): Char

/** Returns a character at the given index or null if the index is out of bounds of this char sequence.
 * @see kotlin.text.getOrNull */
fun CharSequence.getOrNull(index: Int): Char?

/** Groups characters of the original char sequence by the key returned by the given keySelector function applied to each character and returns a map where each group key is associated with a list of corresponding characters.
 * @see kotlin.text.groupBy */
fun <K> CharSequence.groupBy(keySelector: (Char) -> K): Map<K, List<Char>>

/** Groups values returned by the valueTransform function applied to each character of the original char sequence by the key returned by the given keySelector function applied to the character and returns a map where each group key is associated with a list of corresponding values.
 * @see kotlin.text.groupBy */
fun <K, V> CharSequence.groupBy(keySelector: (Char) -> K, valueTransform: (Char) -> V): Map<K, List<V>>

/** Groups characters of the original char sequence by the key returned by the given keySelector function applied to each character and puts to the destination map each group key associated with a list of corresponding characters.
 * @see kotlin.text.groupByTo */
fun <K, M : MutableMap<in K, MutableList<Char>>> CharSequence.groupByTo(destination: M, keySelector: (Char) -> K): M

/** Groups values returned by the valueTransform function applied to each character of the original char sequence by the key returned by the given keySelector function applied to the character and puts to the destination map each group key associated with a list of corresponding values.
 * @see kotlin.text.groupByTo */
fun <K, V, M : MutableMap<in K, MutableList<V>>> CharSequence.groupByTo(destination: M, keySelector: (Char) -> K, valueTransform: (Char) -> V): M

/** Creates a Grouping source from a char sequence to be used later with one of group-and-fold operations using the specified keySelector function to extract a key from each character.
 * @see kotlin.text.groupingBy */
fun <K> CharSequence.groupingBy(crossinline keySelector: (Char) -> K): Grouping<Char, K>

/** Returns true if this CharSequence has Unicode surrogate pair at the specified index.
 * @see kotlin.text.hasSurrogatePairAt */
fun CharSequence.hasSurrogatePairAt(index: Int): Boolean

/** Returns the index within this string of the first occurrence of the specified character, starting from the specified startIndex.
 * @see kotlin.text.indexOf */
fun CharSequence.indexOf(char: Char, startIndex: Int = 0, ignoreCase: Boolean = false): Int

/** Returns the index within this char sequence of the first occurrence of the specified string, starting from the specified startIndex.
 * @see kotlin.text.indexOf */
fun CharSequence.indexOf(string: String, startIndex: Int = 0, ignoreCase: Boolean = false): Int

/** Finds the index of the first occurrence of any of the specified chars in this char sequence, starting from the specified startIndex and optionally ignoring the case.
 * @see kotlin.text.indexOfAny */
fun CharSequence.indexOfAny(chars: CharArray, startIndex: Int = 0, ignoreCase: Boolean = false): Int

/** Finds the index of the first occurrence of any of the specified strings in this char sequence, starting from the specified startIndex and optionally ignoring the case.
 * @see kotlin.text.indexOfAny */
fun CharSequence.indexOfAny(strings: Collection<String>, startIndex: Int = 0, ignoreCase: Boolean = false): Int

/** Returns index of the first character matching the given predicate, or -1 if the char sequence does not contain such character.
 * @see kotlin.text.indexOfFirst */
fun CharSequence.indexOfFirst(predicate: (Char) -> Boolean): Int

/** Returns index of the last character matching the given predicate, or -1 if the char sequence does not contain such character.
 * @see kotlin.text.indexOfLast */
fun CharSequence.indexOfLast(predicate: (Char) -> Boolean): Int

/** Returns the range of valid character indices for this char sequence.
 * @see kotlin.text.indices */
val CharSequence.indices: IntRange

/** Returns true if this char sequence is empty or consists solely of whitespace characters according to Char.isWhitespace.
 * @see kotlin.text.isBlank */
fun CharSequence.isBlank(): Boolean

/** Returns true if this char sequence is empty (contains no characters).
 * @see kotlin.text.isEmpty */
fun CharSequence.isEmpty(): Boolean

/** Returns true if this char sequence is not empty and contains some characters except whitespace characters.
 * @see kotlin.text.isNotBlank */
fun CharSequence.isNotBlank(): Boolean

/** Returns true if this char sequence is not empty.
 * @see kotlin.text.isNotEmpty */
fun CharSequence.isNotEmpty(): Boolean

/** Returns true if this nullable char sequence is either null or empty or consists solely of whitespace characters.
 * @see kotlin.text.isNullOrBlank */
fun CharSequence?.isNullOrBlank(): Boolean

/** Returns true if this nullable char sequence is either null or empty.
 * @see kotlin.text.isNullOrEmpty */
fun CharSequence?.isNullOrEmpty(): Boolean

/** Iterator for characters of the given char sequence.
 * @see kotlin.text.iterator */
fun CharSequence.iterator(): CharIterator

/** Returns the last character.
 * @see kotlin.text.last */
fun CharSequence.last(): Char

/** Returns the last character matching the given predicate.
 * @see kotlin.text.last */
fun CharSequence.last(predicate: (Char) -> Boolean): Char

/** Returns the index of the last character in the char sequence or -1 if it is empty.
 * @see kotlin.text.lastIndex */
val CharSequence.lastIndex: Int

/** Returns the index within this char sequence of the last occurrence of the specified character, starting from the specified startIndex.
 * @see kotlin.text.lastIndexOf */
fun CharSequence.lastIndexOf(char: Char, startIndex: Int = lastIndex, ignoreCase: Boolean = false): Int

/** Returns the index within this char sequence of the last occurrence of the specified string, starting from the specified startIndex.
 * @see kotlin.text.lastIndexOf */
fun CharSequence.lastIndexOf(string: String, startIndex: Int = lastIndex, ignoreCase: Boolean = false): Int

/** Finds the index of the last occurrence of any of the specified chars in this char sequence, starting from the specified startIndex and optionally ignoring the case.
 * @see kotlin.text.lastIndexOfAny */
fun CharSequence.lastIndexOfAny(chars: CharArray, startIndex: Int = lastIndex, ignoreCase: Boolean = false): Int

/** Finds the index of the last occurrence of any of the specified strings in this char sequence, starting from the specified startIndex and optionally ignoring the case.
 * @see kotlin.text.lastIndexOfAny */
fun CharSequence.lastIndexOfAny(strings: Collection<String>, startIndex: Int = lastIndex, ignoreCase: Boolean = false): Int

/** Returns the last character, or null if the char sequence is empty.
 * @see kotlin.text.lastOrNull */
fun CharSequence.lastOrNull(): Char?

/** Returns the last character matching the given predicate, or null if no such character was found.
 * @see kotlin.text.lastOrNull */
fun CharSequence.lastOrNull(predicate: (Char) -> Boolean): Char?

/** Splits this char sequence to a list of lines delimited by any of the following character sequences: CRLF, LF or CR.
 * @see kotlin.text.lines */
fun CharSequence.lines(): List<String>

/** Splits this char sequence to a sequence of lines delimited by any of the following character sequences: CRLF, LF or CR.
 * @see kotlin.text.lineSequence */
fun CharSequence.lineSequence(): Sequence<String>

/** Returns a list containing the results of applying the given transform function to each character in the original char sequence.
 * @see kotlin.text.map */
fun <R> CharSequence.map(transform: (Char) -> R): List<R>

/** Returns a list containing the results of applying the given transform function to each character and its index in the original char sequence.
 * @see kotlin.text.mapIndexed */
fun <R> CharSequence.mapIndexed(transform: (index: Int, Char) -> R): List<R>

/** Returns a list containing only the non-null results of applying the given transform function to each character and its index in the original char sequence.
 * @see kotlin.text.mapIndexedNotNull */
fun <R : Any> CharSequence.mapIndexedNotNull(transform: (index: Int, Char) -> R?): List<R>

/** Applies the given transform function to each character and its index in the original char sequence and appends only the non-null results to the given destination.
 * @see kotlin.text.mapIndexedNotNullTo */
fun <R : Any, C : MutableCollection<in R>> CharSequence.mapIndexedNotNullTo(destination: C, transform: (index: Int, Char) -> R?): C

/** Applies the given transform function to each character and its index in the original char sequence and appends the results to the given destination.
 * @see kotlin.text.mapIndexedTo */
fun <R, C : MutableCollection<in R>> CharSequence.mapIndexedTo(destination: C, transform: (index: Int, Char) -> R): C

/** Returns a list containing only the non-null results of applying the given transform function to each character in the original char sequence.
 * @see kotlin.text.mapNotNull */
fun <R : Any> CharSequence.mapNotNull(transform: (Char) -> R?): List<R>

/** Applies the given transform function to each character in the original char sequence and appends only the non-null results to the given destination.
 * @see kotlin.text.mapNotNullTo */
fun <R : Any, C : MutableCollection<in R>> CharSequence.mapNotNullTo(destination: C, transform: (Char) -> R?): C

/** Applies the given transform function to each character of the original char sequence and appends the results to the given destination.
 * @see kotlin.text.mapTo */
fun <R, C : MutableCollection<in R>> CharSequence.mapTo(destination: C, transform: (Char) -> R): C

/** Returns true if this char sequence matches the given regular expression.
 * @see kotlin.text.matches */
fun CharSequence.matches(regex: Regex): Boolean

/** Returns the largest character.
 * @see kotlin.text.max */
fun CharSequence.max(): Char

/** Warning since 1.4
 * @see kotlin.text.max */
fun CharSequence.max(): Char?

/** Returns the first character yielding the largest value of the given selector function.
 * @see kotlin.text.maxBy */
fun <R : Comparable<R>> CharSequence.maxBy(selector: (Char) -> R): Char

/** Warning since 1.4
 * @see kotlin.text.maxBy */
fun <R : Comparable<R>> CharSequence.maxBy(selector: (Char) -> R): Char?

/** Returns the first character yielding the largest value of the given selector function or null if there are no characters.
 * @see kotlin.text.maxByOrNull */
fun <R : Comparable<R>> CharSequence.maxByOrNull(selector: (Char) -> R): Char?

/** Use `CharSequence.maxOf(selector: (Char) -> Double)` to obtain `Double`.
 * @see kotlin.text.maxOf */
fun CharSequence.maxOf(selector: (Char) -> Double): Double

/** Returns the largest value among all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.maxOf */
fun CharSequence.maxOf(selector: (Char) -> Float): Float

/** Returns the largest value among all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.maxOf */
fun <R : Comparable<R>> CharSequence.maxOf(selector: (Char) -> R): R

/** Use `CharSequence.maxOfOrNull(selector: (Char) -> Double)` to obtain `Double?`.
 * @see kotlin.text.maxOfOrNull */
fun CharSequence.maxOfOrNull(selector: (Char) -> Double): Double?

/** Returns the largest value among all values produced by selector function applied to each character in the char sequence or null if the char sequence is empty.
 * @see kotlin.text.maxOfOrNull */
fun CharSequence.maxOfOrNull(selector: (Char) -> Float): Float?

/** Returns the largest value among all values produced by selector function applied to each character in the char sequence or null if the char sequence is empty.
 * @see kotlin.text.maxOfOrNull */
fun <R : Comparable<R>> CharSequence.maxOfOrNull(selector: (Char) -> R): R?

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.maxOfWith */
fun <R> CharSequence.maxOfWith(comparator: Comparator<in R>, selector: (Char) -> R): R

/** Returns the largest value according to the provided comparator among all values produced by selector function applied to each character in the char sequence or null if the char sequence is empty.
 * @see kotlin.text.maxOfWithOrNull */
fun <R> CharSequence.maxOfWithOrNull(comparator: Comparator<in R>, selector: (Char) -> R): R?

/** Returns the largest character or null if the char sequence is empty.
 * @see kotlin.text.maxOrNull */
fun CharSequence.maxOrNull(): Char?

/** Returns the first character having the largest value according to the provided comparator.
 * @see kotlin.text.maxWith */
fun CharSequence.maxWith(comparator: Comparator<in Char>): Char

/** Warning since 1.4
 * @see kotlin.text.maxWith */
fun CharSequence.maxWith(comparator: Comparator<in Char>): Char?

/** Returns the first character having the largest value according to the provided comparator or null if there are no characters.
 * @see kotlin.text.maxWithOrNull */
fun CharSequence.maxWithOrNull(comparator: Comparator<in Char>): Char?

/** Returns the smallest character.
 * @see kotlin.text.min */
fun CharSequence.min(): Char

/** Warning since 1.4
 * @see kotlin.text.min */
fun CharSequence.min(): Char?

/** Returns the first character yielding the smallest value of the given selector function.
 * @see kotlin.text.minBy */
fun <R : Comparable<R>> CharSequence.minBy(selector: (Char) -> R): Char

/** Warning since 1.4
 * @see kotlin.text.minBy */
fun <R : Comparable<R>> CharSequence.minBy(selector: (Char) -> R): Char?

/** Returns the first character yielding the smallest value of the given selector function or null if there are no characters.
 * @see kotlin.text.minByOrNull */
fun <R : Comparable<R>> CharSequence.minByOrNull(selector: (Char) -> R): Char?

/** Use `CharSequence.minOf(selector: (Char) -> Double)` to obtain `Double`.
 * @see kotlin.text.minOf */
fun CharSequence.minOf(selector: (Char) -> Double): Double

/** Returns the smallest value among all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.minOf */
fun CharSequence.minOf(selector: (Char) -> Float): Float

/** Returns the smallest value among all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.minOf */
fun <R : Comparable<R>> CharSequence.minOf(selector: (Char) -> R): R

/** Use `CharSequence.minOfOrNull(selector: (Char) -> Double)` to obtain `Double?`.
 * @see kotlin.text.minOfOrNull */
fun CharSequence.minOfOrNull(selector: (Char) -> Double): Double?

/** Returns the smallest value among all values produced by selector function applied to each character in the char sequence or null if the char sequence is empty.
 * @see kotlin.text.minOfOrNull */
fun CharSequence.minOfOrNull(selector: (Char) -> Float): Float?

/** Returns the smallest value among all values produced by selector function applied to each character in the char sequence or null if the char sequence is empty.
 * @see kotlin.text.minOfOrNull */
fun <R : Comparable<R>> CharSequence.minOfOrNull(selector: (Char) -> R): R?

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.minOfWith */
fun <R> CharSequence.minOfWith(comparator: Comparator<in R>, selector: (Char) -> R): R

/** Returns the smallest value according to the provided comparator among all values produced by selector function applied to each character in the char sequence or null if the char sequence is empty.
 * @see kotlin.text.minOfWithOrNull */
fun <R> CharSequence.minOfWithOrNull(comparator: Comparator<in R>, selector: (Char) -> R): R?

/** Returns the smallest character or null if the char sequence is empty.
 * @see kotlin.text.minOrNull */
fun CharSequence.minOrNull(): Char?

/** Returns the first character having the smallest value according to the provided comparator.
 * @see kotlin.text.minWith */
fun CharSequence.minWith(comparator: Comparator<in Char>): Char

/** Warning since 1.4
 * @see kotlin.text.minWith */
fun CharSequence.minWith(comparator: Comparator<in Char>): Char?

/** Returns the first character having the smallest value according to the provided comparator or null if there are no characters.
 * @see kotlin.text.minWithOrNull */
fun CharSequence.minWithOrNull(comparator: Comparator<in Char>): Char?

/** Returns true if the char sequence has no characters.
 * @see kotlin.text.none */
fun CharSequence.none(): Boolean

/** Returns true if no characters match the given predicate.
 * @see kotlin.text.none */
fun CharSequence.none(predicate: (Char) -> Boolean): Boolean

/** Returns a char sequence with content of this char sequence padded at the end to the specified length with the specified character or space.
 * @see kotlin.text.padEnd */
fun CharSequence.padEnd(length: Int, padChar: Char = ' '): CharSequence

/** Returns a char sequence with content of this char sequence padded at the beginning to the specified length with the specified character or space.
 * @see kotlin.text.padStart */
fun CharSequence.padStart(length: Int, padChar: Char = ' '): CharSequence

/** Splits the original char sequence into a pair of char sequences, where first char sequence contains characters for which predicate yielded true, while second char sequence contains characters for which predicate yielded false.
 * @see kotlin.text.partition */
fun CharSequence.partition(predicate: (Char) -> Boolean): Pair<CharSequence, CharSequence>

/** Returns a random character from this char sequence.
 * @see kotlin.text.random */
fun CharSequence.random(): Char

/** Returns a random character from this char sequence using the specified source of randomness.
 * @see kotlin.text.random */
fun CharSequence.random(random: Random): Char

/** Returns a random character from this char sequence, or null if this char sequence is empty.
 * @see kotlin.text.randomOrNull */
fun CharSequence.randomOrNull(): Char?

/** Returns a random character from this char sequence using the specified source of randomness, or null if this char sequence is empty.
 * @see kotlin.text.randomOrNull */
fun CharSequence.randomOrNull(random: Random): Char?

/** Accumulates value starting with the first character and applying operation from left to right to current accumulator value and each character.
 * @see kotlin.text.reduce */
fun CharSequence.reduce(operation: (acc: Char, Char) -> Char): Char

/** Accumulates value starting with the first character and applying operation from left to right to current accumulator value and each character with its index in the original char sequence.
 * @see kotlin.text.reduceIndexed */
fun CharSequence.reduceIndexed(operation: (index: Int, acc: Char, Char) -> Char): Char

/** Accumulates value starting with the first character and applying operation from left to right to current accumulator value and each character with its index in the original char sequence.
 * @see kotlin.text.reduceIndexedOrNull */
fun CharSequence.reduceIndexedOrNull(operation: (index: Int, acc: Char, Char) -> Char): Char?

/** Accumulates value starting with the first character and applying operation from left to right to current accumulator value and each character.
 * @see kotlin.text.reduceOrNull */
fun CharSequence.reduceOrNull(operation: (acc: Char, Char) -> Char): Char?

/** Accumulates value starting with the last character and applying operation from right to left to each character and current accumulator value.
 * @see kotlin.text.reduceRight */
fun CharSequence.reduceRight(operation: (Char, acc: Char) -> Char): Char

/** Accumulates value starting with the last character and applying operation from right to left to each character with its index in the original char sequence and current accumulator value.
 * @see kotlin.text.reduceRightIndexed */
fun CharSequence.reduceRightIndexed(operation: (index: Int, Char, acc: Char) -> Char): Char

/** Accumulates value starting with the last character and applying operation from right to left to each character with its index in the original char sequence and current accumulator value.
 * @see kotlin.text.reduceRightIndexedOrNull */
fun CharSequence.reduceRightIndexedOrNull(operation: (index: Int, Char, acc: Char) -> Char): Char?

/** Accumulates value starting with the last character and applying operation from right to left to each character and current accumulator value.
 * @see kotlin.text.reduceRightOrNull */
fun CharSequence.reduceRightOrNull(operation: (Char, acc: Char) -> Char): Char?

/** Returns true if the specified range in this char sequence is equal to the specified range in another char sequence.
 * @see kotlin.text.regionMatches */
fun CharSequence.regionMatches(thisOffset: Int, other: CharSequence, otherOffset: Int, length: Int, ignoreCase: Boolean = false): Boolean

/** If this char sequence starts with the given prefix, returns a new char sequence with the prefix removed. Otherwise, returns a new char sequence with the same characters.
 * @see kotlin.text.removePrefix */
fun CharSequence.removePrefix(prefix: CharSequence): CharSequence

/** Returns a CharSequence obtained by removing the specified subsequence from this char sequence.
 * @see kotlin.text.removeRange */
fun CharSequence.removeRange(startIndex: Int, endIndex: Int): CharSequence

/** Returns a CharSequence obtained by removing the specified subsequence from this char sequence.
 * @see kotlin.text.removeRange */
fun CharSequence.removeRange(range: IntRange): CharSequence

/** If this char sequence ends with the given suffix, returns a new char sequence with the suffix removed. Otherwise, returns a new char sequence with the same characters.
 * @see kotlin.text.removeSuffix */
fun CharSequence.removeSuffix(suffix: CharSequence): CharSequence

/** When this char sequence starts with the given prefix and ends with the given suffix, returns a new char sequence having both the given prefix and suffix removed. Otherwise, returns a new char sequence with the same characters.
 * @see kotlin.text.removeSurrounding */
fun CharSequence.removeSurrounding(prefix: CharSequence, suffix: CharSequence): CharSequence

/** When this char sequence starts with and ends with the given delimiter, returns a new char sequence having this delimiter removed both from the start and end. Otherwise, returns a new char sequence with the same characters.
 * @see kotlin.text.removeSurrounding */
fun CharSequence.removeSurrounding(delimiter: CharSequence): CharSequence

/** Returns a string containing this char sequence repeated n times.
 * @see kotlin.text.repeat */
fun CharSequence.repeat(n: Int): String

/** Replaces all occurrences of the given regular expression regex in this char sequence with the specified replacement expression.
 * @see kotlin.text.replace */
fun CharSequence.replace(regex: Regex, replacement: String): String

/** Returns a new string obtained by replacing each substring of this char sequence that matches the given regular expression with the result of the given function transform that takes MatchResult and returns a string to be used as a replacement for that match.
 * @see kotlin.text.replace */
fun CharSequence.replace(regex: Regex, noinline transform: (MatchResult) -> CharSequence): String

/** Replaces the first occurrence of the given regular expression regex in this char sequence with the specified replacement expression.
 * @see kotlin.text.replaceFirst */
fun CharSequence.replaceFirst(regex: Regex, replacement: String): String

/** Returns a char sequence with content of this char sequence where its part at the given range is replaced with the replacement char sequence.
 * @see kotlin.text.replaceRange */
fun CharSequence.replaceRange(startIndex: Int, endIndex: Int, replacement: CharSequence): CharSequence

/** Returns a char sequence with content of this char sequence where its part at the given range is replaced with the replacement char sequence.
 * @see kotlin.text.replaceRange */
fun CharSequence.replaceRange(range: IntRange, replacement: CharSequence): CharSequence

/** Returns a char sequence with characters in reversed order.
 * @see kotlin.text.reversed */
fun CharSequence.reversed(): CharSequence

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each character and current accumulator value that starts with initial value.
 * @see kotlin.text.runningFold */
fun <R> CharSequence.runningFold(initial: R, operation: (acc: R, Char) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each character, its index in the original char sequence and current accumulator value that starts with initial value.
 * @see kotlin.text.runningFoldIndexed */
fun <R> CharSequence.runningFoldIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each character and current accumulator value that starts with the first character of this char sequence.
 * @see kotlin.text.runningReduce */
fun CharSequence.runningReduce(operation: (acc: Char, Char) -> Char): List<Char>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each character, its index in the original char sequence and current accumulator value that starts with the first character of this char sequence.
 * @see kotlin.text.runningReduceIndexed */
fun CharSequence.runningReduceIndexed(operation: (index: Int, acc: Char, Char) -> Char): List<Char>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each character and current accumulator value that starts with initial value.
 * @see kotlin.text.scan */
fun <R> CharSequence.scan(initial: R, operation: (acc: R, Char) -> R): List<R>

/** Returns a list containing successive accumulation values generated by applying operation from left to right to each character, its index in the original char sequence and current accumulator value that starts with initial value.
 * @see kotlin.text.scanIndexed */
fun <R> CharSequence.scanIndexed(initial: R, operation: (index: Int, acc: R, Char) -> R): List<R>

/** Returns the single character, or throws an exception if the char sequence is empty or has more than one character.
 * @see kotlin.text.single */
fun CharSequence.single(): Char

/** Returns the single character matching the given predicate, or throws exception if there is no or more than one matching character.
 * @see kotlin.text.single */
fun CharSequence.single(predicate: (Char) -> Boolean): Char

/** Returns single character, or null if the char sequence is empty or has more than one character.
 * @see kotlin.text.singleOrNull */
fun CharSequence.singleOrNull(): Char?

/** Returns the single character matching the given predicate, or null if character was not found or more than one character was found.
 * @see kotlin.text.singleOrNull */
fun CharSequence.singleOrNull(predicate: (Char) -> Boolean): Char?

/** Returns a char sequence containing characters of the original char sequence at the specified range of indices.
 * @see kotlin.text.slice */
fun CharSequence.slice(indices: IntRange): CharSequence

/** Returns a char sequence containing characters of the original char sequence at specified indices.
 * @see kotlin.text.slice */
fun CharSequence.slice(indices: Iterable<Int>): CharSequence

/** Splits this char sequence to a list of strings around occurrences of the specified delimiters.
 * @see kotlin.text.split */
fun CharSequence.split(vararg delimiters: String, ignoreCase: Boolean = false, limit: Int = 0): List<String>

/** Splits this char sequence to a list of strings around occurrences of the specified delimiters.
 * @see kotlin.text.split */
fun CharSequence.split(vararg delimiters: Char, ignoreCase: Boolean = false, limit: Int = 0): List<String>

/** Splits this char sequence to a list of strings around matches of the given regular expression.
 * @see kotlin.text.split */
fun CharSequence.split(regex: Regex, limit: Int = 0): List<String>

/** Splits this char sequence around matches of the given regular expression.
 * @see kotlin.text.split */
fun CharSequence.split(regex: Pattern, limit: Int = 0): List<String>

/** Splits this char sequence to a sequence of strings around occurrences of the specified delimiters.
 * @see kotlin.text.splitToSequence */
fun CharSequence.splitToSequence(vararg delimiters: String, ignoreCase: Boolean = false, limit: Int = 0): Sequence<String>

/** Splits this char sequence to a sequence of strings around occurrences of the specified delimiters.
 * @see kotlin.text.splitToSequence */
fun CharSequence.splitToSequence(vararg delimiters: Char, ignoreCase: Boolean = false, limit: Int = 0): Sequence<String>

/** Splits this char sequence to a sequence of strings around matches of the given regular expression.
 * @see kotlin.text.splitToSequence */
fun CharSequence.splitToSequence(regex: Regex, limit: Int = 0): Sequence<String>

/** Returns true if this char sequence starts with the specified character.
 * @see kotlin.text.startsWith */
fun CharSequence.startsWith(char: Char, ignoreCase: Boolean = false): Boolean

/** Returns true if this char sequence starts with the specified prefix.
 * @see kotlin.text.startsWith */
fun CharSequence.startsWith(prefix: CharSequence, ignoreCase: Boolean = false): Boolean

/** Returns true if a substring of this char sequence starting at the specified offset startIndex starts with the specified prefix.
 * @see kotlin.text.startsWith */
fun CharSequence.startsWith(prefix: CharSequence, startIndex: Int, ignoreCase: Boolean = false): Boolean

/** Returns a subsequence of this char sequence specified by the given range of indices.
 * @see kotlin.text.subSequence */
fun CharSequence.subSequence(range: IntRange): CharSequence

/** Returns a substring of chars from a range of this char sequence starting at the startIndex and ending right before the endIndex.
 * @see kotlin.text.substring */
fun CharSequence.substring(startIndex: Int, endIndex: Int = length): String

/** Returns a substring of chars at indices from the specified range of this char sequence.
 * @see kotlin.text.substring */
fun CharSequence.substring(range: IntRange): String

/** Warning since 1.5
 * @see kotlin.text.sumBy */
fun CharSequence.sumBy(selector: (Char) -> Int): Int

/** Warning since 1.5
 * @see kotlin.text.sumByDouble */
fun CharSequence.sumByDouble(selector: (Char) -> Double): Double

/** Use `CharSequence.sumOf(selector: (Char) -> Double)` to obtain `Double`.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> Double): Double

/** Use `CharSequence.sumOf(selector: (Char) -> Int)` to obtain `Int`.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> Int): Int

/** Returns the sum of all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> Long): Long

/** Use `CharSequence.sumOf(selector: (Char) -> UInt)` to obtain `UInt`.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> UInt): UInt

/** Returns the sum of all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> ULong): ULong

/** Use `CharSequence.sumOf(selector: (Char) -> BigDecimal)` to obtain `BigDecimal`.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> BigDecimal): BigDecimal

/** Returns the sum of all values produced by selector function applied to each character in the char sequence.
 * @see kotlin.text.sumOf */
fun CharSequence.sumOf(selector: (Char) -> BigInteger): BigInteger

/** Returns a subsequence of this char sequence containing the first n characters from this char sequence, or the entire char sequence if this char sequence is shorter.
 * @see kotlin.text.take */
fun CharSequence.take(n: Int): CharSequence

/** Returns a subsequence of this char sequence containing the last n characters from this char sequence, or the entire char sequence if this char sequence is shorter.
 * @see kotlin.text.takeLast */
fun CharSequence.takeLast(n: Int): CharSequence

/** Returns a subsequence of this char sequence containing last characters that satisfy the given predicate.
 * @see kotlin.text.takeLastWhile */
fun CharSequence.takeLastWhile(predicate: (Char) -> Boolean): CharSequence

/** Returns a subsequence of this char sequence containing the first characters that satisfy the given predicate.
 * @see kotlin.text.takeWhile */
fun CharSequence.takeWhile(predicate: (Char) -> Boolean): CharSequence

/** Appends all characters to the given destination collection.
 * @see kotlin.text.toCollection */
fun <C : MutableCollection<in Char>> CharSequence.toCollection(destination: C): C

/** Returns a new HashSet of all characters.
 * @see kotlin.text.toHashSet */
fun CharSequence.toHashSet(): HashSet<Char>

/** Returns a List containing all characters.
 * @see kotlin.text.toList */
fun CharSequence.toList(): List<Char>

/** Returns a new MutableList filled with all characters of this char sequence.
 * @see kotlin.text.toMutableList */
fun CharSequence.toMutableList(): MutableList<Char>

/** Returns a Set of all characters.
 * @see kotlin.text.toSet */
fun CharSequence.toSet(): Set<Char>

/** Returns a new SortedSet of all characters.
 * @see kotlin.text.toSortedSet */
fun CharSequence.toSortedSet(): SortedSet<Char>

/** Returns a subsequence of this char sequence having leading and trailing characters matching the predicate removed.
 * @see kotlin.text.trim */
fun CharSequence.trim(predicate: (Char) -> Boolean): CharSequence

/** Returns a subsequence of this char sequence having leading and trailing characters from the chars array removed.
 * @see kotlin.text.trim */
fun CharSequence.trim(vararg chars: Char): CharSequence

/** Returns a subsequence of this char sequence having leading and trailing whitespace removed.
 * @see kotlin.text.trim */
fun CharSequence.trim(): CharSequence

/** Returns a subsequence of this char sequence having trailing characters matching the predicate removed.
 * @see kotlin.text.trimEnd */
fun CharSequence.trimEnd(predicate: (Char) -> Boolean): CharSequence

/** Returns a subsequence of this char sequence having trailing characters from the chars array removed.
 * @see kotlin.text.trimEnd */
fun CharSequence.trimEnd(vararg chars: Char): CharSequence

/** Returns a subsequence of this char sequence having trailing whitespace removed.
 * @see kotlin.text.trimEnd */
fun CharSequence.trimEnd(): CharSequence

/** Returns a subsequence of this char sequence having leading characters matching the predicate removed.
 * @see kotlin.text.trimStart */
fun CharSequence.trimStart(predicate: (Char) -> Boolean): CharSequence

/** Returns a subsequence of this char sequence having leading characters from the chars array removed.
 * @see kotlin.text.trimStart */
fun CharSequence.trimStart(vararg chars: Char): CharSequence

/** Returns a subsequence of this char sequence having leading whitespace removed.
 * @see kotlin.text.trimStart */
fun CharSequence.trimStart(): CharSequence

/** Returns a list of snapshots of the window of the given size sliding along this char sequence with the given step, where each snapshot is a string.
 * @see kotlin.text.windowed */
fun CharSequence.windowed(size: Int, step: Int = 1, partialWindows: Boolean = false): List<String>

/** Returns a list of results of applying the given transform function to an each char sequence representing a view over the window of the given size sliding along this char sequence with the given step.
 * @see kotlin.text.windowed */
fun <R> CharSequence.windowed(size: Int, step: Int = 1, partialWindows: Boolean = false, transform: (CharSequence) -> R): List<R>

/** Returns a sequence of snapshots of the window of the given size sliding along this char sequence with the given step, where each snapshot is a string.
 * @see kotlin.text.windowedSequence */
fun CharSequence.windowedSequence(size: Int, step: Int = 1, partialWindows: Boolean = false): Sequence<String>

/** Returns a sequence of results of applying the given transform function to an each char sequence representing a view over the window of the given size sliding along this char sequence with the given step.
 * @see kotlin.text.windowedSequence */
fun <R> CharSequence.windowedSequence(size: Int, step: Int = 1, partialWindows: Boolean = false, transform: (CharSequence) -> R): Sequence<R>

/** Returns a lazy Iterable that wraps each character of the original char sequence into an IndexedValue containing the index of that character and the character itself.
 * @see kotlin.text.withIndex */
fun CharSequence.withIndex(): Iterable<IndexedValue<Char>>

/** Returns a list of pairs built from the characters of this and the other char sequences with the same index The returned list has length of the shortest char sequence.
 * @see kotlin.text.zip */
fun CharSequence.zip(other: CharSequence): List<Pair<Char, Char>>

/** Returns a list of values built from the characters of this and the other char sequences with the same index using the provided transform function applied to each pair of characters. The returned list has length of the shortest char sequence.
 * @see kotlin.text.zip */
fun <V> CharSequence.zip(other: CharSequence, transform: (a: Char, b: Char) -> V): List<V>

/** Returns a list of pairs of each two adjacent characters in this char sequence.
 * @see kotlin.text.zipWithNext */
fun CharSequence.zipWithNext(): List<Pair<Char, Char>>

/** Returns a list containing the results of applying the given transform function to an each pair of two adjacent characters in this char sequence.
 * @see kotlin.text.zipWithNext */
fun <R> CharSequence.zipWithNext(transform: (a: Char, b: Char) -> R): List<R>
