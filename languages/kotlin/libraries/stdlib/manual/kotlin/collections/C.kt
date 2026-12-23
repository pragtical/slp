package kotlin.collections

/** Returns this array if it's not empty or the result of calling defaultValue function if the array is empty.
 * @see kotlin.collections.ifEmpty */
fun <C : Array<*>, R, R> C.ifEmpty(defaultValue: () -> R): R

/** Returns this collection if it's not empty or the result of calling defaultValue function if the collection is empty.
 * @see kotlin.collections.ifEmpty */
fun <C : Collection<*>, R, R> C.ifEmpty(defaultValue: () -> R): R

/** Performs the given action on each element and returns the collection itself afterwards.
 * @see kotlin.collections.onEach */
fun <T, C : Iterable<T>> C.onEach(action: (T) -> Unit): C

/** Performs the given action on each element, providing sequential index with the element, and returns the collection itself afterwards.
 * @see kotlin.collections.onEachIndexed */
fun <T, C : Iterable<T>> C.onEachIndexed(action: (index: Int, T) -> Unit): C
