package kotlin.native

/** Typealias describing custom exception reporting hook. */
typealias ReportUnhandledExceptionHook = (Throwable) -> Unit
