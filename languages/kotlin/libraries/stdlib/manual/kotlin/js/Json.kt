package kotlin.js

/** Adds key-value pairs from other to this. Returns the original receiver.
 * @see kotlin.js.add */
fun Json.add(other: Json): Json

/** An interface for indexing access to a collection of key-value pairs, where type of key is String and type of value is Any?. */
interface Json {
}

/** Calls to the function will be translated to indexing operation (square brackets) on the receiver with propertyName as the argument. */
fun Json.get(propertyName: String): Any?

/** Calls of the function will be translated to an assignment of value to the receiver indexed (with square brackets/index operation) with propertyName. */
fun Json.set(propertyName: String, value: Any?): Unit
