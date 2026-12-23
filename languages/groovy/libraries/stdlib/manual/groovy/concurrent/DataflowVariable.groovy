import groovy.concurrent.DataflowVariable;

/** Use `groovy.concurrent.DataflowVariable` to access these members. */
class DataflowVariable {

  /** Binds this variable to the given value. Can only be called once; subsequent calls throw IllegalStateException. */
  void bind(T value);

  /** Binds this variable to an error. Any thread awaiting the value will receive the exception. */
  void bindError(Throwable error);

  /** * Attempts to cancel the computation. If the computation has not yet started * or is still running, it will be cancelled with a CancellationException. * * */
  boolean cancel();

  /** * Returns a new Awaitable that, if this one completes exceptionally, * applies the given function to the exception to produce a recovery value. * The throwable passed to the function is deeply unwrapped to strip JDK * wrapper layers. * * */
  Awaitable<T> exceptionally(Function<Throwable, ? extends T> fn);

  /** * Blocks until the computation completes and returns the result. * * */
  T get();

  /** * Blocks until the computation completes or the timeout expires. * * */
  T get(long timeout, TimeUnit unit);

  /** Returns true if this variable has been bound to a value or an error. */
  boolean isBound();

  /** * Returns true if the computation was cancelled before completing normally. * * */
  boolean isCancelled();

  /** * Returns true if this computation completed exceptionally * (including cancellation). * * */
  boolean isCompletedExceptionally();

  /** * Returns true if the computation has completed (normally, * exceptionally, or via cancellation). * * */
  boolean isDone();

  /** Groovy operator overload: variable << value binds the value. */
  DataflowVariable<T> leftShift(T value);

  /** * Returns a new Awaitable whose result is obtained by applying the * given function to this awaitable's result when it completes. * * */
  <U> public Awaitable<U> then(Function<? super T, ? extends U> fn);

  /** * Returns a new Awaitable produced by applying the given async * function to this awaitable's result, flattening the nested Awaitable. * This is the monadic flatMap operation for awaitables. * * */
  <U> public Awaitable<U> thenCompose(Function<? super T, ? extends Awaitable<U>> fn);

  /** * Converts this Awaitable to a JDK CompletableFuture * for interoperability with APIs that require it. * * */
  CompletableFuture<T> toCompletableFuture();

  /** Returns the current bound state in a diagnostic form. */
  String toString();

}
