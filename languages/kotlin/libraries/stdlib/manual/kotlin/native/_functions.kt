package kotlin.native

/** Returns a user-defined unhandled exception hook set by setUnhandledExceptionHook or null if no user-defined hooks were set. */
fun getUnhandledExceptionHook(): ReportUnhandledExceptionHook?

/** Warning since 1.9 */
fun immutableBlobOf(vararg elements: Short): ImmutableBlob

/** Warning since 1.9 */
fun initRuntimeIfNeeded(): Unit

/** This property always returns true, its usages can be safely removed. */
fun isExperimentalMM(): Boolean

/** Performs the default processing of unhandled exception. */
fun processUnhandledException(throwable: Throwable): Unit

/** Installs an unhandled exception hook and returns an old hook, or null if no user-defined hooks were previously set. */
fun setUnhandledExceptionHook(hook: ReportUnhandledExceptionHook?): ReportUnhandledExceptionHook?

/** Use `terminateWithUnhandledException(throwable: Throwable)` to obtain `Nothing`. */
fun terminateWithUnhandledException(throwable: Throwable): Nothing

/** Use `vectorOf(f0: Float, f1: Float, f2: Float, f3: Float)` to obtain `Vector128`. */
fun vectorOf(f0: Float, f1: Float, f2: Float, f3: Float): Vector128

/** Warning since 1.9 */
fun vectorOf(f0: Int, f1: Int, f2: Int, f3: Int): Vector128
