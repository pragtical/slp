package kotlin

/** Returns the result of onSuccess for the encapsulated value if this instance represents success or the result of onFailure function for the encapsulated Throwable exception if it is failure.
 * @see kotlin.fold */
fun <R, T> Result<T>.fold(onSuccess: (value: T) -> R, onFailure: (exception: Throwable) -> R): R

/** Returns the encapsulated value if this instance represents success or the defaultValue if it is failure.
 * @see kotlin.getOrDefault */
fun <R, T : R> Result<T>.getOrDefault(defaultValue: R): R

/** Returns the encapsulated value if this instance represents success or the result of onFailure function for the encapsulated Throwable exception if it is failure.
 * @see kotlin.getOrElse */
fun <R, T : R> Result<T>.getOrElse(onFailure: (exception: Throwable) -> R): R

/** Returns the encapsulated value if this instance represents success or throws the encapsulated Throwable exception if it is failure.
 * @see kotlin.getOrThrow */
fun <T> Result<T>.getOrThrow(): T

/** Returns the encapsulated result of the given transform function applied to the encapsulated value if this instance represents success or the original encapsulated Throwable exception if it is failure.
 * @see kotlin.map */
fun <R, T> Result<T>.map(transform: (value: T) -> R): Result<R>

/** Returns the encapsulated result of the given transform function applied to the encapsulated value if this instance represents success or the original encapsulated Throwable exception if it is failure.
 * @see kotlin.mapCatching */
fun <R, T> Result<T>.mapCatching(transform: (value: T) -> R): Result<R>

/** Performs the given action on the encapsulated Throwable exception if this instance represents failure. Returns the original Result unchanged.
 * @see kotlin.onFailure */
fun <T> Result<T>.onFailure(action: (exception: Throwable) -> Unit): Result<T>

/** Performs the given action on the encapsulated value if this instance represents success. Returns the original Result unchanged.
 * @see kotlin.onSuccess */
fun <T> Result<T>.onSuccess(action: (value: T) -> Unit): Result<T>

/** Returns the encapsulated result of the given transform function applied to the encapsulated Throwable exception if this instance represents failure or the original encapsulated value if it is success.
 * @see kotlin.recover */
fun <R, T : R> Result<T>.recover(transform: (exception: Throwable) -> R): Result<R>

/** Returns the encapsulated result of the given transform function applied to the encapsulated Throwable exception if this instance represents failure or the original encapsulated value if it is success.
 * @see kotlin.recoverCatching */
fun <R, T : R> Result<T>.recoverCatching(transform: (exception: Throwable) -> R): Result<R>

/** A discriminated union that encapsulates a successful outcome with a value of type T or a failure with an arbitrary Throwable exception. */
class Result<out T> : Serializable {
}

/** Companion object for Result class that contains its constructor functions success and failure. */
object Result.Companion {
}

/** Returns the encapsulated Throwable exception if this instance represents failure or null if it is success. */
fun Result.exceptionOrNull(): Throwable?

/** Returns the encapsulated value if this instance represents success or null if it is failure. */
fun Result.getOrNull(): T?

/** Returns true if this instance represents a failed outcome. In this case isSuccess returns false. */
val Result.isFailure: Boolean

/** Returns true if this instance represents a successful outcome. In this case isFailure returns false. */
val Result.isSuccess: Boolean

/** Returns a string Success(v) if this instance represents success where v is a string representation of the value or a string Failure(x) if it is failure where x is a string representation of the exception. */
fun Result.toString(): String
