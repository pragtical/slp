package kotlin

/** Represents an object that may hold resources, like open files or network connections, until close is called. */
interface AutoCloseable {
}

/** Releases the resources held by this object. */
fun AutoCloseable.close(): Unit
