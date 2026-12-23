import groovy.concurrent.Awaitable;

/** Use `groovy.concurrent.Awaitable` to access these members. */
class Awaitable {

  /** Returns an Awaitable that completes when all given sources complete successfully, with a list of their results in order. */
  static Awaitable<List<Object>> all(Object sources);

  /** Returns an Awaitable that completes when all given sources have settled (succeeded or failed), with a list of AwaitResult objects describing each outcome. */
  static Awaitable<List<AwaitResult<Object>>> allSettled(Object sources);

  /** Returns an Awaitable that completes when the first of the given sources completes, with the winner's result. */
  <T> public static Awaitable<T> any(Object sources);

  /** Attempts to cancel the computation. If the computation has not yet started or is still running, it will be cancelled with a CancellationException. */
  boolean cancel();

  /** Adapts the given source and returns a new awaitable that yields the supplied fallback value if the timeout expires first. */
  <T> public static Awaitable<T> completeOnTimeout(Object source, T fallback, long duration, TimeUnit unit);

  /** Returns a new Awaitable that completes with the supplied fallback value if this computation does not finish before the timeout expires. */
  Awaitable<T> completeOnTimeout(T fallback, long duration, TimeUnit unit);

  /** Adapts the given source and returns a new awaitable that yields the supplied fallback value if the timeout expires first. */
  <T> public static Awaitable<T> completeOnTimeoutMillis(Object source, T fallback, long timeoutMillis);

  /** Returns a new Awaitable that completes with the supplied fallback value if this computation does not finish before the timeout expires. */
  Awaitable<T> completeOnTimeoutMillis(T fallback, long timeoutMillis);

  /** Returns an Awaitable that completes after the specified delay. Does not block any thread; the delay is handled by a scheduled executor. */
  static Awaitable<Void> delay(long milliseconds);

  /** Returns an Awaitable that completes after the specified delay. */
  static Awaitable<Void> delay(long duration, TimeUnit unit);

  /** Returns a new Awaitable that, if this one completes exceptionally, applies the given function to the exception to produce a recovery value. The throwable passed to the function is deeply unwrapped to strip JDK wrapper layers. */
  Awaitable<T> exceptionally(Function<Throwable, ? extends T> fn);

  /** Returns an already-failed Awaitable with the given exception. */
  <T> public static Awaitable<T> failed(Throwable error);

  /** Returns an Awaitable that completes with the result of the first source that succeeds. Individual failures are silently absorbed; only when all sources have failed does the returned awaitable reject with an aggregate CompletionException (message "All N tasks failed", cause = first failure, remaining failures as suppressed). Under await exception transparency the cause is rethrown. */
  <T> public static Awaitable<T> first(Object sources);

  /** Converts the given source to an Awaitable. */
  <T> public static Awaitable<T> from(Object source);

  /** Blocks until the computation completes and returns the result. */
  T get();

  /** Blocks until the computation completes or the timeout expires. */
  T get(long timeout, TimeUnit unit);

  /** Returns the current executor used for async operations. */
  static Executor getExecutor();

  /** Spawns a lightweight task on the default executor. */
  <T> public static Awaitable<T> go(Supplier<T> supplier);

  /** Returns a new Awaitable that handles both the successful and the exceptional completion paths in a single continuation. */
  <U> public Awaitable<U> handle(BiFunction<? super T, Throwable, ? extends U> fn);

  /** Returns true if the computation was cancelled before completing normally. */
  boolean isCancelled();

  /** Returns true if this computation completed exceptionally (including cancellation). */
  boolean isCompletedExceptionally();

  /** Returns true if the computation has completed (normally, exceptionally, or via cancellation). */
  boolean isDone();

  /** Returns true if the running JVM supports virtual threads (JDK 21+). */
  static boolean isVirtualThreadsAvailable();

  /** Returns an already-completed Awaitable with the given value. Useful for returning a pre-computed result from an API that requires an Awaitable return type. */
  <T> public static Awaitable<T> of(T value);

  /** Adapts the given source and applies a non-blocking fail-fast timeout with explicit TimeUnit. */
  <T> public static Awaitable<T> orTimeout(Object source, long duration, TimeUnit unit);

  /** Returns a new Awaitable that fails with TimeoutException if this computation does not complete within the specified duration. */
  Awaitable<T> orTimeout(long duration, TimeUnit unit);

  /** Adapts the given source to an Awaitable and applies a non-blocking fail-fast timeout. Returns a new awaitable that fails with TimeoutException if the source does not complete before the deadline elapses. */
  <T> public static Awaitable<T> orTimeoutMillis(Object source, long timeoutMillis);

  /** Returns a new Awaitable that fails with TimeoutException if this computation does not complete within the specified milliseconds. */
  Awaitable<T> orTimeoutMillis(long timeoutMillis);

  /** Sets the executor to use for async operations. */
  static void setExecutor(Executor executor);

  /** Returns a new Awaitable whose result is obtained by applying the given function to this awaitable's result when it completes. */
  <U> public Awaitable<U> then(Function<? super T, ? extends U> fn);

  /** Returns a new Awaitable that, when this one completes normally, invokes the given consumer and completes with null. */
  Awaitable<Void> thenAccept(Consumer<? super T> action);

  /** Returns a new Awaitable produced by applying the given async function to this awaitable's result, flattening the nested Awaitable. This is the monadic flatMap operation for awaitables. */
  <U> public Awaitable<U> thenCompose(Function<? super T, ? extends Awaitable<U>> fn);

  /** Converts this Awaitable to a JDK CompletableFuture for interoperability with APIs that require it. */
  CompletableFuture<T> toCompletableFuture();

  /** Returns a new Awaitable that invokes the given action when this computation completes, regardless of success or failure. */
  Awaitable<T> whenComplete(BiConsumer<? super T, ? super Throwable> action);

  /** Convenience delegate to AsyncScope.withScope. Creates a structured concurrency scope, executes the body within it, and ensures all child tasks complete before returning. */
  <T> public static T withScope(Function<AsyncScope, T> body);

}
