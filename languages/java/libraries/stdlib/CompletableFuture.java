import java.util.concurrent.CompletableFuture;

/**
 * A `Future` that may be explicitly completed (setting its value and status), and may be used as a `CompletionStage`, supporting dependent functions and actions that trigger upon its completion.
 */
public class CompletableFuture extends Future, CompletionStage {

  /**
   * Creates a new incomplete CompletableFuture.
   */
  public CompletableFuture();

  /**
   * Returns a new CompletableFuture that is asynchronously completed by a task running in the `ForkJoinPool#commonPool()` with the value obtained by calling the given Supplier.
   * @param supplier a function returning the value to be used to complete the returned CompletableFuture
   * @return the new CompletableFuture
   */
  public static CompletableFuture<U> supplyAsync(Supplier<U> supplier);

  /**
   * Returns a new CompletableFuture that is asynchronously completed by a task running in the given executor with the value obtained by calling the given Supplier.
   * @param supplier a function returning the value to be used to complete the returned CompletableFuture
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletableFuture
   */
  public static CompletableFuture<U> supplyAsync(Supplier<U> supplier, Executor executor);

  /**
   * Returns a new CompletableFuture that is asynchronously completed by a task running in the `ForkJoinPool#commonPool()` after it runs the given action.
   * @param runnable the action to run before completing the returned CompletableFuture
   * @return the new CompletableFuture
   */
  public static CompletableFuture<Void> runAsync(Runnable runnable);

  /**
   * Returns a new CompletableFuture that is asynchronously completed by a task running in the given executor after it runs the given action.
   * @param runnable the action to run before completing the returned CompletableFuture
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletableFuture
   */
  public static CompletableFuture<Void> runAsync(Runnable runnable, Executor executor);

  /**
   * Returns a new CompletableFuture that is already completed with the given value.
   * @param value the value
   * @return the completed CompletableFuture
   */
  public static CompletableFuture<U> completedFuture(U value);

  /**
   * Returns `true` if completed in any fashion: normally, exceptionally, or via cancellation.
   * @return `true` if completed
   */
  public boolean isDone();

  /**
   * Waits if necessary for this future to complete, and then returns its result.
   * @return the result value
   * @throws CancellationException if this future was cancelled
   * @throws ExecutionException if this future completed exceptionally
   * @throws InterruptedException if the current thread was interrupted while waiting
   */
  public T get();

  /**
   * Waits if necessary for at most the given time for this future to complete, and then returns its result, if available.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return the result value
   * @throws CancellationException if this future was cancelled
   * @throws ExecutionException if this future completed exceptionally
   * @throws InterruptedException if the current thread was interrupted while waiting
   * @throws TimeoutException if the wait timed out
   */
  public T get(long timeout, TimeUnit unit);

  /**
   * Returns the result value when complete, or throws an (unchecked) exception if completed exceptionally.
   * @return the result value
   * @throws CancellationException if the computation was cancelled
   * @throws CompletionException if this future completed exceptionally or a completion computation threw an exception
   */
  public T join();

  /**
   * Returns the result value (or throws any encountered exception) if completed, else returns the given valueIfAbsent.
   * @param valueIfAbsent the value to return if not completed
   * @return the result value, if completed, else the given valueIfAbsent
   * @throws CancellationException if the computation was cancelled
   * @throws CompletionException if this future completed exceptionally or a completion computation threw an exception
   */
  public T getNow(T valueIfAbsent);

  /**
   * Returns the computed result, without waiting.
   * @return the computed result
   * @throws IllegalStateException if the task has not completed or the task did not complete with a result
   */
  public T resultNow();

  /**
   * Returns the exception thrown by the task, without waiting.
   * @return the exception thrown by the task
   * @throws IllegalStateException if the task has not completed, the task completed normally, or the task was cancelled
   */
  public Throwable exceptionNow();

  /**
   * If not already completed, sets the value returned by `#get()` and related methods to the given value.
   * @param value the result value
   * @return `true` if this invocation caused this CompletableFuture to transition to a completed state, else `false`
   */
  public boolean complete(T value);

  /**
   * If not already completed, causes invocations of `#get()` and related methods to throw the given exception.
   * @param ex the exception
   * @return `true` if this invocation caused this CompletableFuture to transition to a completed state, else `false`
   */
  public boolean completeExceptionally(Throwable ex);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed with `this` stage's result as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> thenApply(Function<? super T, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using `this` stage's default asynchronous execution facility, with `this` stage's result as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> thenApplyAsync(Function<? super T, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using the supplied Executor, with `this` stage's result as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<U> thenApplyAsync(Function<? super T, ? extends U> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed with `this` stage's result as the argument to the supplied action.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenAccept(Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using `this` stage's default asynchronous execution facility, with `this` stage's result as the argument to the supplied action.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenAcceptAsync(Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using the supplied Executor, with `this` stage's result as the argument to the supplied action.
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenAcceptAsync(Consumer<? super T> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, executes the given action.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenRun(Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, executes the given action using `this` stage's default asynchronous execution facility.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenRunAsync(Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, executes the given action using the supplied Executor.
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenRunAsync(Runnable action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed with the two results as arguments to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<V> thenCombine(CompletionStage<? extends U> other, BiFunction<? super T, ? super U, ? extends V> fn);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using `this` stage's default asynchronous execution facility, with the two results as arguments to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<V> thenCombineAsync(CompletionStage<? extends U> other, BiFunction<? super T, ? super U, ? extends V> fn);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using the supplied executor, with the two results as arguments to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<V> thenCombineAsync(CompletionStage<? extends U> other, BiFunction<? super T, ? super U, ? extends V> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed with the two results as arguments to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenAcceptBoth(CompletionStage<? extends U> other, BiConsumer<? super T, ? super U> action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using `this` stage's default asynchronous execution facility, with the two results as arguments to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenAcceptBothAsync(CompletionStage<? extends U> other, BiConsumer<? super T, ? super U> action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using the supplied executor, with the two results as arguments to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> thenAcceptBothAsync(CompletionStage<? extends U> other, BiConsumer<? super T, ? super U> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, executes the given action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> runAfterBoth(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, executes the given action using `this` stage's default asynchronous execution facility.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> runAfterBothAsync(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, executes the given action using the supplied executor.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> runAfterBothAsync(CompletionStage<?> other, Runnable action, Executor executor);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed with the corresponding result as argument to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> applyToEither(CompletionStage<? extends T> other, Function<? super T, U> fn);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using `this` stage's default asynchronous execution facility, with the corresponding result as argument to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> applyToEitherAsync(CompletionStage<? extends T> other, Function<? super T, U> fn);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using the supplied executor, with the corresponding result as argument to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<U> applyToEitherAsync(CompletionStage<? extends T> other, Function<? super T, U> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed with the corresponding result as argument to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> acceptEither(CompletionStage<? extends T> other, Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using `this` stage's default asynchronous execution facility, with the corresponding result as argument to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> acceptEitherAsync(CompletionStage<? extends T> other, Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using the supplied executor, with the corresponding result as argument to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> acceptEitherAsync(CompletionStage<? extends T> other, Consumer<? super T> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, executes the given action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> runAfterEither(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, executes the given action using `this` stage's default asynchronous execution facility.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> runAfterEitherAsync(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, executes the given action using the supplied executor.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<Void> runAfterEitherAsync(CompletionStage<?> other, Runnable action, Executor executor);

  /**
   * Returns a new CompletionStage that is completed with the same value as the CompletionStage returned by the given function.
   * @param fn the function to use to compute another CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> thenCompose(Function<? super T, ? extends CompletionStage<U>> fn);

  /**
   * Returns a new CompletionStage that is completed with the same value as the CompletionStage returned by the given function, executed using `this` stage's default asynchronous execution facility.
   * @param fn the function to use to compute another CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> thenComposeAsync(Function<? super T, ? extends CompletionStage<U>> fn);

  /**
   * Returns a new CompletionStage that is completed with the same value as the CompletionStage returned by the given function, executed using the supplied Executor.
   * @param fn the function to use to compute another CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<U> thenComposeAsync(Function<? super T, ? extends CompletionStage<U>> fn, Executor executor);

  /**
   * Returns a new CompletionStage with the same result or exception as `this` stage, that executes the given action when `this` stage completes.
   * @param action the action to perform
   * @return the new CompletionStage
   */
  public CompletableFuture<T> whenComplete(BiConsumer<? super T, ? super Throwable> action);

  /**
   * Returns a new CompletionStage with the same result or exception as `this` stage, that executes the given action using `this` stage's default asynchronous execution facility when `this` stage completes.
   * @param action the action to perform
   * @return the new CompletionStage
   */
  public CompletableFuture<T> whenCompleteAsync(BiConsumer<? super T, ? super Throwable> action);

  /**
   * Returns a new CompletionStage with the same result or exception as `this` stage, that executes the given action using the supplied Executor when `this` stage completes.
   * @param action the action to perform
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<T> whenCompleteAsync(BiConsumer<? super T, ? super Throwable> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes either normally or exceptionally, is executed with `this` stage's result and exception as arguments to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> handle(BiFunction<? super T, Throwable, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes either normally or exceptionally, is executed using `this` stage's default asynchronous execution facility, with `this` stage's result and exception as arguments to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletableFuture<U> handleAsync(BiFunction<? super T, Throwable, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes either normally or exceptionally, is executed using the supplied executor, with `this` stage's result and exception as arguments to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<U> handleAsync(BiFunction<? super T, Throwable, ? extends U> fn, Executor executor);

  /**
   * Returns this CompletableFuture.
   * @return this CompletableFuture
   */
  public CompletableFuture<T> toCompletableFuture();

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is executed with `this` stage's exception as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletableFuture<T> exceptionally(Function<Throwable, ? extends T> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is executed with `this` stage's exception as the argument to the supplied function, using `this` stage's default asynchronous execution facility.
   * @param fn the function to use to compute the value of the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletableFuture<T> exceptionallyAsync(Function<Throwable, ? extends T> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is executed with `this` stage's exception as the argument to the supplied function, using the supplied Executor.
   * @param fn the function to use to compute the value of the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<T> exceptionallyAsync(Function<Throwable, ? extends T> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is composed using the results of the supplied function applied to `this` stage's exception.
   * @param fn the function to use to compute the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletableFuture<T> exceptionallyCompose(Function<Throwable, ? extends CompletionStage<T>> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is composed using the results of the supplied function applied to `this` stage's exception, using `this` stage's default asynchronous execution facility.
   * @param fn the function to use to compute the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletableFuture<T> exceptionallyComposeAsync(Function<Throwable, ? extends CompletionStage<T>> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is composed using the results of the supplied function applied to `this` stage's exception, using the supplied Executor.
   * @param fn the function to use to compute the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletableFuture<T> exceptionallyComposeAsync(Function<Throwable, ? extends CompletionStage<T>> fn, Executor executor);

  /**
   * Returns a new CompletableFuture that is completed when all of the given CompletableFutures complete.
   * @param cfs the CompletableFutures
   * @return a new CompletableFuture that is completed when all of the given CompletableFutures complete
   * @throws NullPointerException if the array or any of its elements are `null`
   */
  public static CompletableFuture<Void> allOf(CompletableFuture<?>... cfs);

  /**
   * Returns a new CompletableFuture that is completed when any of the given CompletableFutures complete, with the same result.
   * @param cfs the CompletableFutures
   * @return a new CompletableFuture that is completed with the result or exception of any of the given CompletableFutures when one completes
   * @throws NullPointerException if the array or any of its elements are `null`
   */
  public static CompletableFuture<Object> anyOf(CompletableFuture<?>... cfs);

  /**
   * If not already completed, completes this CompletableFuture with a `CancellationException`.
   * @param mayInterruptIfRunning this value has no effect in this implementation because interrupts are not used to control processing.
   * @return `true` if this task is now cancelled
   */
  public boolean cancel(boolean mayInterruptIfRunning);

  /**
   * Returns `true` if this CompletableFuture was cancelled before it completed normally.
   * @return `true` if this CompletableFuture was cancelled before it completed normally
   */
  public boolean isCancelled();

  /**
   * Returns `true` if this CompletableFuture completed exceptionally, in any way.
   * @return `true` if this CompletableFuture completed exceptionally
   */
  public boolean isCompletedExceptionally();

  /**
   * Returns the computation state.
   */
  public State state();

  /**
   * Forcibly sets or resets the value subsequently returned by method `#get()` and related methods, whether or not already completed.
   * @param value the completion value
   */
  public void obtrudeValue(T value);

  /**
   * Forcibly causes subsequent invocations of method `#get()` and related methods to throw the given exception, whether or not already completed.
   * @param ex the exception
   * @throws NullPointerException if the exception is null
   */
  public void obtrudeException(Throwable ex);

  /**
   * Returns the estimated number of CompletableFutures whose completions are awaiting completion of this CompletableFuture.
   * @return the number of dependent CompletableFutures
   */
  public int getNumberOfDependents();

  /**
   * Returns a string identifying this CompletableFuture, as well as its completion state.
   * @return a string identifying this CompletableFuture, as well as its state
   */
  public String toString();

  /**
   * Returns a new incomplete CompletableFuture of the type to be returned by a CompletionStage method.
   * @return a new CompletableFuture
   */
  public CompletableFuture<U> newIncompleteFuture();

  /**
   * Returns the default Executor used for async methods that do not specify an Executor.
   * @return the executor
   */
  public Executor defaultExecutor();

  /**
   * Returns a new CompletableFuture that is completed normally with the same value as this CompletableFuture when it completes normally.
   * @return the new CompletableFuture
   */
  public CompletableFuture<T> copy();

  /**
   * Returns a new CompletionStage that is completed normally with the same value as this CompletableFuture when it completes normally, and cannot be independently completed or otherwise used in ways not defined by the methods of interface `CompletionStage`.
   * @return the new CompletionStage
   */
  public CompletionStage<T> minimalCompletionStage();

  /**
   * Completes this CompletableFuture with the result of the given Supplier function invoked from an asynchronous task using the given executor.
   * @param supplier a function returning the value to be used to complete this CompletableFuture
   * @param executor the executor to use for asynchronous execution
   * @return this CompletableFuture
   */
  public CompletableFuture<T> completeAsync(Supplier<? extends T> supplier, Executor executor);

  /**
   * Completes this CompletableFuture with the result of the given Supplier function invoked from an asynchronous task using the default executor.
   * @param supplier a function returning the value to be used to complete this CompletableFuture
   * @return this CompletableFuture
   */
  public CompletableFuture<T> completeAsync(Supplier<? extends T> supplier);

  /**
   * Exceptionally completes this CompletableFuture with a `TimeoutException` if not otherwise completed before the given timeout elapsed.
   * @param timeout how long to wait before completing exceptionally with a TimeoutException, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return this CompletableFuture
   */
  public CompletableFuture<T> orTimeout(long timeout, TimeUnit unit);

  /**
   * Completes this CompletableFuture with the given value if not otherwise completed before the given timeout elapsed.
   * @param value the value to use upon timeout
   * @param timeout how long to wait before completing normally with the given value, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return this CompletableFuture
   */
  public CompletableFuture<T> completeOnTimeout(T value, long timeout, TimeUnit unit);

  /**
   * Returns a new Executor that submits a task to the given base executor after the given delay (or no delay if non-positive).
   * @param delay how long to delay, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `delay` parameter
   * @param executor the base executor
   * @return the new delayed executor
   */
  public static Executor delayedExecutor(long delay, TimeUnit unit, Executor executor);

  /**
   * Returns a new Executor that submits a task to the default executor after the given delay (or no delay if non-positive).
   * @param delay how long to delay, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `delay` parameter
   * @return the new delayed executor
   */
  public static Executor delayedExecutor(long delay, TimeUnit unit);

  /**
   * Returns a new CompletionStage that is already completed with the given value and supports only those methods in interface `CompletionStage`.
   * @param value the value
   * @return the completed CompletionStage
   */
  public static CompletionStage<U> completedStage(U value);

  /**
   * Returns a new CompletableFuture that is already completed exceptionally with the given exception.
   * @param ex the exception
   * @return the exceptionally completed CompletableFuture
   */
  public static CompletableFuture<U> failedFuture(Throwable ex);

  /**
   * Returns a new CompletionStage that is already completed exceptionally with the given exception and supports only those methods in interface `CompletionStage`.
   * @param ex the exception
   * @return the exceptionally completed CompletionStage
   */
  public static CompletionStage<U> failedStage(Throwable ex);
}
