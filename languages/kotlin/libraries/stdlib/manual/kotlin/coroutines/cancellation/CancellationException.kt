package kotlin.coroutines.cancellation

/** Thrown by cancellable suspending functions if the coroutine is cancelled while it is suspended. It indicates normal cancellation of a coroutine. */
class CancellationException : IllegalStateException {
}

/** Construct `CancellationException` with `CancellationException()`. */
class CancellationException() {
}

/** Construct `CancellationException` with `CancellationException(message: String?)`. */
class CancellationException(message: String?) {
}

/** Construct `CancellationException` with `CancellationException(message: String?, cause: Throwable?)`. */
class CancellationException(message: String?, cause: Throwable?) {
}

/** Construct `CancellationException` with `CancellationException(cause: Throwable?)`. */
class CancellationException(cause: Throwable?) {
}
