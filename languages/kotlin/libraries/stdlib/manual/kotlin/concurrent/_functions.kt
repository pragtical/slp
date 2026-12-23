package kotlin.concurrent

/** Creates a new AtomicArray of the given size, where each element is initialized by calling the given init function. */
fun <reified T> AtomicArray(size: Int, init: (Int) -> T): AtomicArray<T>

/** Creates a new AtomicIntArray of the given size, where each element is initialized by calling the given init function. */
fun AtomicIntArray(size: Int, init: (Int) -> Int): AtomicIntArray

/** Creates a new AtomicLongArray of the given size, where each element is initialized by calling the given init function. */
fun AtomicLongArray(size: Int, init: (Int) -> Long): AtomicLongArray

/** Creates a timer that executes the specified action periodically, starting after the specified initialDelay (expressed in milliseconds) and with the interval of period milliseconds between the start of the previous task and the start of the next one. */
fun fixedRateTimer(name: String? = null, daemon: Boolean = false, initialDelay: Long = 0.toLong(), period: Long, crossinline action: TimerTask.() -> Unit): Timer

/** Creates a timer that executes the specified action periodically, starting at the specified startAt date and with the interval of period milliseconds between the start of the previous task and the start of the next one. */
fun fixedRateTimer(name: String? = null, daemon: Boolean = false, startAt: Date, period: Long, crossinline action: TimerTask.() -> Unit): Timer

/** Creates a thread that runs the specified block of code. */
fun thread(start: Boolean = true, isDaemon: Boolean = false, contextClassLoader: ClassLoader? = null, name: String? = null, priority: Int = -1, block: () -> Unit): Thread

/** Creates a timer that executes the specified action periodically, starting after the specified initialDelay (expressed in milliseconds) and with the interval of period milliseconds between the end of the previous task and the start of the next one. */
fun timer(name: String? = null, daemon: Boolean = false, initialDelay: Long = 0.toLong(), period: Long, crossinline action: TimerTask.() -> Unit): Timer

/** Creates a timer that executes the specified action periodically, starting at the specified startAt date and with the interval of period milliseconds between the end of the previous task and the start of the next one. */
fun timer(name: String? = null, daemon: Boolean = false, startAt: Date, period: Long, crossinline action: TimerTask.() -> Unit): Timer

/** Wraps the specified action in a TimerTask. */
fun timerTask(crossinline action: TimerTask.() -> Unit): TimerTask
