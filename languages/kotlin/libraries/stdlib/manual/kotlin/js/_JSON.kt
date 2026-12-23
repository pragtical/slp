package kotlin.js

/** Exposes the JavaScript JSON object to Kotlin. */
object JSON {
}

/** Use `JSON.parse(text: String)` to obtain `T`. */
fun <T> JSON.parse(text: String): T

/** Use `JSON.parse(text: String, reviver: (key: String, value: Any?) -> Any?)` to obtain `T`. */
fun <T> JSON.parse(text: String, reviver: (key: String, value: Any?) -> Any?): T

/** Use `JSON.stringify(o: Any?)` to obtain `String`. */
fun JSON.stringify(o: Any?): String

/** Use `JSON.stringify(o: Any?, replacer: (key: String, value: Any?) -> Any?)` to obtain `String`. */
fun JSON.stringify(o: Any?, replacer: (key: String, value: Any?) -> Any?): String

/** Use `JSON.stringify(o: Any?, replacer: (key: String, value: Any?) -> Any?? = definedExternally, space: Int)` to obtain `String`. */
fun JSON.stringify(o: Any?, replacer: (key: String, value: Any?) -> Any?? = definedExternally, space: Int): String

/** Use `JSON.stringify(o: Any?, replacer: (key: String, value: Any?) -> Any?? = definedExternally, space: String)` to obtain `String`. */
fun JSON.stringify(o: Any?, replacer: (key: String, value: Any?) -> Any?? = definedExternally, space: String): String

/** Use `JSON.stringify(o: Any?, replacer: Array<String>)` to obtain `String`. */
fun JSON.stringify(o: Any?, replacer: Array<String>): String

/** Use `JSON.stringify(o: Any?, replacer: Array<String>, space: Int)` to obtain `String`. */
fun JSON.stringify(o: Any?, replacer: Array<String>, space: Int): String

/** Use `JSON.stringify(o: Any?, replacer: Array<String>, space: String)` to obtain `String`. */
fun JSON.stringify(o: Any?, replacer: Array<String>, space: String): String
