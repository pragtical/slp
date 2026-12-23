package kotlin.js

/** Exposes the JavaScript RegExp object to Kotlin. */
class RegExp {
}

/** Use `RegExp.exec(str: String)` to obtain `RegExpMatch?`. */
fun RegExp.exec(str: String): RegExpMatch?

/** Use `RegExp.global` to obtain `Boolean`. */
val RegExp.global: Boolean

/** Use `RegExp.ignoreCase` to obtain `Boolean`. */
val RegExp.ignoreCase: Boolean

/** The lastIndex is a read/write integer property of regular expressions that specifies the index at which to start the next match. */
var RegExp.lastIndex: Int

/** Use `RegExp.multiline` to obtain `Boolean`. */
val RegExp.multiline: Boolean

/** Construct `RegExp` with `RegExp(pattern: String, flags: String? = definedExternally)`. */
class RegExp(pattern: String, flags: String? = definedExternally) {
}

/** Use `RegExp.test(str: String)` to obtain `Boolean`. */
fun RegExp.test(str: String): Boolean

/** Returns a string representation of the object. */
fun RegExp.toString(): String

/** Resets the regular expression so that subsequent RegExp.test and RegExp.exec calls will match starting with the beginning of the input string.
 * @see kotlin.js.reset */
fun RegExp.reset(): Unit
