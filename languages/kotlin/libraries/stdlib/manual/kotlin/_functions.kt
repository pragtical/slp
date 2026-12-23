package kotlin

/** Returns an array containing the specified elements. */
fun <reified T> arrayOf(vararg elements: T): Array<T>

/** Returns an array containing the specified elements. */
fun <T> arrayOf(vararg elements: T): Array<T>

/** Returns an array of objects of the given type with the given size, initialized with null values. */
fun <reified T> arrayOfNulls(size: Int): Array<T?>

/** Returns an array of objects of the given type with the given size, initialized with null values. */
fun <T> arrayOfNulls(size: Int): Array<T?>

/** Throws an AssertionError if the value is false and runtime assertions have been enabled on the JVM using the -ea JVM option. */
fun assert(value: Boolean): Unit

/** Throws an AssertionError calculated by lazyMessage if the value is false and runtime assertions have been enabled on the JVM using the -ea JVM option. */
fun assert(value: Boolean, lazyMessage: () -> Any): Unit

/** Returns an AutoCloseable instance that executes the specified closeAction upon invocation of its close() function. */
fun AutoCloseable(crossinline closeAction: () -> Unit): AutoCloseable

/** Returns an array containing the specified boolean values. */
fun booleanArrayOf(vararg elements: Boolean): BooleanArray

/** Returns an array containing the specified Byte numbers. */
fun byteArrayOf(vararg elements: Byte): ByteArray

/** Creates a Char with the specified code, or throws an exception if the code is out of Char.MIN_VALUE.code..Char.MAX_VALUE.code. */
fun Char(code: Int): Char

/** Creates a Char with the specified code. */
fun Char(code: UShort): Char

/** Returns an array containing the specified characters. */
fun charArrayOf(vararg elements: Char): CharArray

/** Throws an IllegalStateException if the value is false. */
fun check(value: Boolean): Unit

/** Throws an IllegalStateException with the result of calling lazyMessage if the value is false. */
fun check(value: Boolean, lazyMessage: () -> Any): Unit

/** Throws an IllegalStateException if the value is null. Otherwise returns the not null value. */
fun <T : Any> checkNotNull(value: T?): T

/** Throws an IllegalStateException with the result of calling lazyMessage if the value is null. Otherwise returns the not null value. */
fun <T : Any> checkNotNull(value: T?, lazyMessage: () -> Any): T

/** Runs the specified block with the given value in context scope. */
fun <T, R> context(with: T, block: context(T) () -> R): R

/** Use `context(a: A, b: B, block: context(A, B) () -> R)` to obtain `R`. */
fun <A, B, R> context(a: A, b: B, block: context(A, B) () -> R): R

/** Use `context(a: A, b: B, c: C, block: context(A, B, C) () -> R)` to obtain `R`. */
fun <A, B, C, R> context(a: A, b: B, c: C, block: context(A, B, C) () -> R): R

/** Use `context(a: A, b: B, c: C, d: D, block: context(A, B, C, D) () -> R)` to obtain `R`. */
fun <A, B, C, D, R> context(a: A, b: B, c: C, d: D, block: context(A, B, C, D) () -> R): R

/** Use `context(a: A, b: B, c: C, d: D, e: E, block: context(A, B, C, D, E) () -> R)` to obtain `R`. */
fun <A, B, C, D, E, R> context(a: A, b: B, c: C, d: D, e: E, block: context(A, B, C, D, E) () -> R): R

/** Runs the specified block with the given values in context scope. */
fun <A, B, C, D, E, F, R> context(a: A, b: B, c: C, d: D, e: E, f: F, block: context(A, B, C, D, E, F) () -> R): R

/** Retrieves the context argument, extension or dispatch receiver in scope with the given type. The compiler ensures that at least one such given value exists. If more than one is found, more nested scopes are prioritized, and otherwise an ambiguity error is raised by the compiler. */
fun <A> contextOf(): A

/** Returns an array containing the specified Double numbers. */
fun doubleArrayOf(vararg elements: Double): DoubleArray

/** Returns an empty array of the specified type T. */
fun <reified T> emptyArray(): Array<T>

/** Returns an empty array of the specified type T. */
fun <T> emptyArray(): Array<T>

/** Returns the enum entry of type T with the specified name. */
fun <reified T : Enum<T>> enumValueOf(name: String): T

/** Returns an array containing enum entries of the enum type T. */
fun <reified T : Enum<T>> enumValues(): Array<T>

/** Throws an IllegalStateException with the given message. */
fun error(message: Any): Nothing

/** Returns an array containing the specified Float numbers. */
fun floatArrayOf(vararg elements: Float): FloatArray

/** Checks condition, and if it is true, runs the block and returns its result. Returns null otherwise. */
fun <T> ifOrNull(condition: Boolean, block: () -> T): T?

/** Returns an array containing the specified Int numbers. */
fun intArrayOf(vararg elements: Int): IntArray

/** Creates a new instance of the Lazy that uses the specified initialization function initializer and the default thread-safety mode LazyThreadSafetyMode.SYNCHRONIZED. The lock used is both platform- and implementation- specific detail. */
fun <T> lazy(initializer: () -> T): Lazy<T>

/** Creates a new instance of the Lazy that uses the specified initialization function initializer and thread-safety mode. */
fun <T> lazy(mode: LazyThreadSafetyMode, initializer: () -> T): Lazy<T>

/** Warning since 1.9 */
fun <T> lazy(lock: Any?, initializer: () -> T): Lazy<T>

/** Creates a new instance of the Lazy that is already initialized with the specified value. */
fun <T> lazyOf(value: T): Lazy<T>

/** Returns an array containing the specified Long numbers. */
fun longArrayOf(vararg elements: Long): LongArray

/** Executes the given function action specified number of times. */
fun repeat(times: Int, action: (Int) -> Unit): Unit

/** Throws an IllegalArgumentException if the value is false. */
fun require(value: Boolean): Unit

/** Throws an IllegalArgumentException with the result of calling lazyMessage if the value is false. */
fun require(value: Boolean, lazyMessage: () -> Any): Unit

/** Throws an IllegalArgumentException if the value is null. Otherwise returns the not null value. */
fun <T : Any> requireNotNull(value: T?): T

/** Throws an IllegalArgumentException with the result of calling lazyMessage if the value is null. Otherwise returns the not null value. */
fun <T : Any> requireNotNull(value: T?, lazyMessage: () -> Any): T

/** Calls the specified function block and returns its result. */
fun <R> run(block: () -> R): R

/** Calls the specified function block and returns its encapsulated result if invocation was successful, catching any Throwable exception that was thrown from the block function execution and encapsulating it as a failure. */
fun <R> runCatching(block: () -> R): Result<R>

/** Returns an array containing the specified Short numbers. */
fun shortArrayOf(vararg elements: Short): ShortArray

/** A functional type builder that ensures the given block has a suspend modifier and can be used as a suspend function. */
fun <R> suspend(noinline block: suspend () -> R): suspend () -> R

/** Warning since 1.6 */
fun <R> synchronized(lock: Any, block: () -> R): R

/** Always throws NotImplementedError stating that operation is not implemented. */
fun TODO(): Nothing

/** Always throws NotImplementedError stating that operation is not implemented. */
fun TODO(reason: String): Nothing

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
fun UByteArray(size: Int, init: (Int) -> UByte): UByteArray

/** Use `ubyteArrayOf(vararg elements: UByte)` to obtain `UByteArray`. */
fun ubyteArrayOf(vararg elements: UByte): UByteArray

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
fun UIntArray(size: Int, init: (Int) -> UInt): UIntArray

/** Use `uintArrayOf(vararg elements: UInt)` to obtain `UIntArray`. */
fun uintArrayOf(vararg elements: UInt): UIntArray

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
fun ULongArray(size: Int, init: (Int) -> ULong): ULongArray

/** Use `ulongArrayOf(vararg elements: ULong)` to obtain `ULongArray`. */
fun ulongArrayOf(vararg elements: ULong): ULongArray

/** Creates a new array of the specified size, where each element is calculated by calling the specified init function. */
fun UShortArray(size: Int, init: (Int) -> UShort): UShortArray

/** Use `ushortArrayOf(vararg elements: UShort)` to obtain `UShortArray`. */
fun ushortArrayOf(vararg elements: UShort): UShortArray

/** Calls the specified function block with the given receiver as its receiver and returns its result. */
fun <T, R> with(receiver: T, block: T.() -> R): R
