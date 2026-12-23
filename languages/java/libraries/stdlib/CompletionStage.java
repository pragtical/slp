import java.util.concurrent.CompletionStage;

/**
 * A stage of a possibly asynchronous computation, that performs an action or computes a value when another CompletionStage completes.
 */
public interface CompletionStage {

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed with `this` stage's result as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> thenApply(Function<? super T, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using `this` stage's default asynchronous execution facility, with `this` stage's result as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> thenApplyAsync(Function<? super T, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using the supplied Executor, with `this` stage's result as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<U> thenApplyAsync(Function<? super T, ? extends U> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed with `this` stage's result as the argument to the supplied action.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenAccept(Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using `this` stage's default asynchronous execution facility, with `this` stage's result as the argument to the supplied action.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenAcceptAsync(Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, is executed using the supplied Executor, with `this` stage's result as the argument to the supplied action.
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenAcceptAsync(Consumer<? super T> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, executes the given action.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenRun(Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, executes the given action using `this` stage's default asynchronous execution facility.
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenRunAsync(Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` stage completes normally, executes the given action using the supplied Executor.
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenRunAsync(Runnable action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed with the two results as arguments to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<V> thenCombine(CompletionStage<? extends U> other, BiFunction<? super T, ? super U, ? extends V> fn);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using `this` stage's default asynchronous execution facility, with the two results as arguments to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<V> thenCombineAsync(CompletionStage<? extends U> other, BiFunction<? super T, ? super U, ? extends V> fn);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using the supplied executor, with the two results as arguments to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<V> thenCombineAsync(CompletionStage<? extends U> other, BiFunction<? super T, ? super U, ? extends V> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed with the two results as arguments to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenAcceptBoth(CompletionStage<? extends U> other, BiConsumer<? super T, ? super U> action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using `this` stage's default asynchronous execution facility, with the two results as arguments to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenAcceptBothAsync(CompletionStage<? extends U> other, BiConsumer<? super T, ? super U> action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, is executed using the supplied executor, with the two results as arguments to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<Void> thenAcceptBothAsync(CompletionStage<? extends U> other, BiConsumer<? super T, ? super U> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, executes the given action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> runAfterBoth(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, executes the given action using `this` stage's default asynchronous execution facility.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> runAfterBothAsync(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when `this` and the other given stage both complete normally, executes the given action using the supplied executor.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<Void> runAfterBothAsync(CompletionStage<?> other, Runnable action, Executor executor);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed with the corresponding result as argument to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> applyToEither(CompletionStage<? extends T> other, Function<? super T, U> fn);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using `this` stage's default asynchronous execution facility, with the corresponding result as argument to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> applyToEitherAsync(CompletionStage<? extends T> other, Function<? super T, U> fn);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using the supplied executor, with the corresponding result as argument to the supplied function.
   * @param other the other CompletionStage
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<U> applyToEitherAsync(CompletionStage<? extends T> other, Function<? super T, U> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed with the corresponding result as argument to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> acceptEither(CompletionStage<? extends T> other, Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using `this` stage's default asynchronous execution facility, with the corresponding result as argument to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> acceptEitherAsync(CompletionStage<? extends T> other, Consumer<? super T> action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, is executed using the supplied executor, with the corresponding result as argument to the supplied action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<Void> acceptEitherAsync(CompletionStage<? extends T> other, Consumer<? super T> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, executes the given action.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> runAfterEither(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, executes the given action using `this` stage's default asynchronous execution facility.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<Void> runAfterEitherAsync(CompletionStage<?> other, Runnable action);

  /**
   * Returns a new CompletionStage that, when either `this` or the other given stage complete normally, executes the given action using the supplied executor.
   * @param other the other CompletionStage
   * @param action the action to perform before completing the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<Void> runAfterEitherAsync(CompletionStage<?> other, Runnable action, Executor executor);

  /**
   * Returns a new CompletionStage that is completed with the same value as the CompletionStage returned by the given function.
   * @param fn the function to use to compute another CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> thenCompose(Function<? super T, ? extends CompletionStage<U>> fn);

  /**
   * Returns a new CompletionStage that is completed with the same value as the CompletionStage returned by the given function, executed using `this` stage's default asynchronous execution facility.
   * @param fn the function to use to compute another CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> thenComposeAsync(Function<? super T, ? extends CompletionStage<U>> fn);

  /**
   * Returns a new CompletionStage that is completed with the same value as the CompletionStage returned by the given function, executed using the supplied Executor.
   * @param fn the function to use to compute another CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<U> thenComposeAsync(Function<? super T, ? extends CompletionStage<U>> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes either normally or exceptionally, is executed with `this` stage's result and exception as arguments to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> handle(BiFunction<? super T, Throwable, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes either normally or exceptionally, is executed using `this` stage's default asynchronous execution facility, with `this` stage's result and exception as arguments to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @return the new CompletionStage
   */
  public CompletionStage<U> handleAsync(BiFunction<? super T, Throwable, ? extends U> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes either normally or exceptionally, is executed using the supplied executor, with `this` stage's result and exception as arguments to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<U> handleAsync(BiFunction<? super T, Throwable, ? extends U> fn, Executor executor);

  /**
   * Returns a new CompletionStage with the same result or exception as `this` stage, that executes the given action when `this` stage completes.
   * @param action the action to perform
   * @return the new CompletionStage
   */
  public CompletionStage<T> whenComplete(BiConsumer<? super T, ? super Throwable> action);

  /**
   * Returns a new CompletionStage with the same result or exception as `this` stage, that executes the given action using `this` stage's default asynchronous execution facility when `this` stage completes.
   * @param action the action to perform
   * @return the new CompletionStage
   */
  public CompletionStage<T> whenCompleteAsync(BiConsumer<? super T, ? super Throwable> action);

  /**
   * Returns a new CompletionStage with the same result or exception as `this` stage, that executes the given action using the supplied Executor when `this` stage completes.
   * @param action the action to perform
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<T> whenCompleteAsync(BiConsumer<? super T, ? super Throwable> action, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is executed with `this` stage's exception as the argument to the supplied function.
   * @param fn the function to use to compute the value of the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletionStage<T> exceptionally(Function<Throwable, ? extends T> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is executed with `this` stage's exception as the argument to the supplied function, using `this` stage's default asynchronous execution facility.
   * @param fn the function to use to compute the value of the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletionStage<T> exceptionallyAsync(Function<Throwable, ? extends T> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is executed with `this` stage's exception as the argument to the supplied function, using the supplied Executor.
   * @param fn the function to use to compute the value of the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<T> exceptionallyAsync(Function<Throwable, ? extends T> fn, Executor executor);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is composed using the results of the supplied function applied to `this` stage's exception.
   * @param fn the function to use to compute the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletionStage<T> exceptionallyCompose(Function<Throwable, ? extends CompletionStage<T>> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is composed using the results of the supplied function applied to `this` stage's exception, using `this` stage's default asynchronous execution facility.
   * @param fn the function to use to compute the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @return the new CompletionStage
   */
  public CompletionStage<T> exceptionallyComposeAsync(Function<Throwable, ? extends CompletionStage<T>> fn);

  /**
   * Returns a new CompletionStage that, when `this` stage completes exceptionally, is composed using the results of the supplied function applied to `this` stage's exception, using the supplied Executor.
   * @param fn the function to use to compute the returned CompletionStage if `this` CompletionStage completed exceptionally
   * @param executor the executor to use for asynchronous execution
   * @return the new CompletionStage
   */
  public CompletionStage<T> exceptionallyComposeAsync(Function<Throwable, ? extends CompletionStage<T>> fn, Executor executor);

  /**
   * Returns a `CompletableFuture` maintaining the same completion properties as `this` stage.
   * @return the CompletableFuture
   */
  public CompletableFuture<T> toCompletableFuture();
}
