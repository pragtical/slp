package kotlin.js

/** Exposes the console API to Kotlin. */
interface Console {
}

/** Use `Console.debug(vararg o: Any?)` for its side effects. */
fun Console.debug(vararg o: Any?): Unit

/** Use `Console.dir(o: Any)` for its side effects. */
fun Console.dir(o: Any): Unit

/** Use `Console.error(vararg o: Any?)` for its side effects. */
fun Console.error(vararg o: Any?): Unit

/** Use `Console.info(vararg o: Any?)` for its side effects. */
fun Console.info(vararg o: Any?): Unit

/** Use `Console.log(vararg o: Any?)` for its side effects. */
fun Console.log(vararg o: Any?): Unit

/** Use `Console.warn(vararg o: Any?)` for its side effects. */
fun Console.warn(vararg o: Any?): Unit
