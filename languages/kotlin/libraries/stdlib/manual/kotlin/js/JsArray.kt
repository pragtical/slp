package kotlin.js

/** Use `JsArray<T>.get(index: Int)` to obtain `T?`.
 * @see kotlin.js.get */
fun <T> JsArray<T>.get(index: Int): T?

/** Use `JsArray<T>.get(index: Int)` to obtain `T?`.
 * @see kotlin.js.get */
fun <T : JsAny?> JsArray<T>.get(index: Int): T?

/** JavaScript Array */
typealias JsArray<T> = Array<T>

/** Construct `JsArray` with `JsArray()`. */
class JsArray() {
}

/** Use `JsArray.length` to obtain `Int`. */
val JsArray.length: Int

/** Use `JsArray<*>.length` to obtain `Int`.
 * @see kotlin.js.length */
val JsArray<*>.length: Int

/** Use `JsArray<T>.set(index: Int, value: T)` for its side effects.
 * @see kotlin.js.set */
fun <T> JsArray<T>.set(index: Int, value: T): Unit

/** Use `JsArray<T>.set(index: Int, value: T)` for its side effects.
 * @see kotlin.js.set */
fun <T : JsAny?> JsArray<T>.set(index: Int, value: T): Unit

/** Use `JsArray<T>.toArray()` to obtain `Array<T>`.
 * @see kotlin.js.toArray */
fun <T> JsArray<T>.toArray(): Array<T>

/** Returns a new Array containing all the elements of this JsArray.
 * @see kotlin.js.toArray */
fun <T : JsAny?> JsArray<T>.toArray(): Array<T>

/** Returns a new List containing all the elements of this JsArray.
 * @see kotlin.js.toList */
fun <T> JsArray<T>.toList(): List<T>

/** Returns a new List containing all the elements of this JsArray.
 * @see kotlin.js.toList */
fun <T : JsAny?> JsArray<T>.toList(): List<T>
