import java.util.concurrent.ForkJoinTask;

/**
 * Abstract base class for tasks that run within a `ForkJoinPool`.
 */
public class ForkJoinTask extends Future, Serializable {

  /**
   * Arranges to asynchronously execute this task in the pool the current task is running in, if applicable, or using the `ForkJoinPool#commonPool()` if not `#inForkJoinPool`.
   * @return `this`, to simplify usage
   */
  public ForkJoinTask<V> fork();

  /**
   * Returns the result of the computation when it `is done`.
   * @return the computed result
   */
  public V join();

  /**
   * Commences performing this task, awaits its completion if necessary, and returns its result, or throws an (unchecked) `RuntimeException` or `Error` if the underlying computation did so.
   * @return the computed result
   */
  public V invoke();

  /**
   * Forks the given tasks, returning when `isDone` holds for each task or an (unchecked) exception is encountered, in which case the exception is rethrown.
   * @param t1 the first task
   * @param t2 the second task
   * @throws NullPointerException if any task is null
   */
  public static void invokeAll(ForkJoinTask<?> t1, ForkJoinTask<?> t2);

  /**
   * Forks the given tasks, returning when `isDone` holds for each task or an (unchecked) exception is encountered, in which case the exception is rethrown.
   * @param tasks the tasks
   * @throws NullPointerException if any task is null
   */
  public static void invokeAll(ForkJoinTask<?>... tasks);

  /**
   * Forks all tasks in the specified collection, returning when `isDone` holds for each task or an (unchecked) exception is encountered, in which case the exception is rethrown.
   * @param tasks the collection of tasks
   * @return the tasks argument, to simplify usage
   * @throws NullPointerException if tasks or any element are null
   */
  public static Collection<T> invokeAll(Collection<T> tasks);

  /**
   * Attempts to cancel execution of this task.
   * @param mayInterruptIfRunning this value has no effect in the default implementation because interrupts are not used to control cancellation.
   * @return `true` if this task is now cancelled
   */
  public boolean cancel(boolean mayInterruptIfRunning);

  /**
   * Returns `true` if this task completed.
   * @return `true` if this task completed
   */
  public boolean isDone();

  /**
   * Returns `true` if this task was cancelled before it completed normally.
   * @return `true` if this task was cancelled before it completed
   */
  public boolean isCancelled();

  /**
   * Returns `true` if this task threw an exception or was cancelled.
   * @return `true` if this task threw an exception or was cancelled
   */
  public boolean isCompletedAbnormally();

  /**
   * Returns `true` if this task completed without throwing an exception and was not cancelled.
   * @return `true` if this task completed without throwing an exception and was not cancelled
   */
  public boolean isCompletedNormally();

  /**
   * Returns the computation state.
   */
  public State state();

  /**
   * Returns the computed result, without waiting.
   * @return the computed result
   * @throws IllegalStateException if the task has not completed or the task did not complete with a result
   */
  public V resultNow();

  /**
   * Returns the exception thrown by the task, without waiting.
   * @return the exception thrown by the task
   * @throws IllegalStateException if the task has not completed, the task completed normally, or the task was cancelled
   */
  public Throwable exceptionNow();

  /**
   * Returns the exception thrown by the base computation, or a `CancellationException` if cancelled, or `null` if none or if the method has not yet completed.
   * @return the exception, or `null` if none
   */
  public Throwable getException();

  /**
   * Completes this task abnormally, and if not already aborted or cancelled, causes it to throw the given exception upon `join` and related operations.
   * @param ex the exception to throw. If this exception is not a `RuntimeException` or `Error`, the actual exception thrown will be a `RuntimeException` with cause `ex`.
   */
  public void completeExceptionally(Throwable ex);

  /**
   * Completes this task, and if not already aborted or cancelled, returning the given value as the result of subsequent invocations of `join` and related operations.
   * @param value the result value for this task
   */
  public void complete(V value);

  /**
   * Completes this task normally without setting a value.
   */
  public void quietlyComplete();

  /**
   * Waits if necessary for the computation to complete, and then retrieves its result.
   * @return the computed result
   * @throws CancellationException if the computation was cancelled
   * @throws ExecutionException if the computation threw an exception
   * @throws InterruptedException if the current thread is not a member of a ForkJoinPool and was interrupted while waiting
   */
  public V get();

  /**
   * Waits if necessary for at most the given time for the computation to complete, and then retrieves its result, if available.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return the computed result
   * @throws CancellationException if the computation was cancelled
   * @throws ExecutionException if the computation threw an exception
   * @throws InterruptedException if the current thread is not a member of a ForkJoinPool and was interrupted while waiting
   * @throws TimeoutException if the wait timed out
   */
  public V get(long timeout, TimeUnit unit);

  /**
   * Joins this task, without returning its result or throwing its exception.
   */
  public void quietlyJoin();

  /**
   * Commences performing this task and awaits its completion if necessary, without returning its result or throwing its exception.
   */
  public void quietlyInvoke();

  /**
   * Tries to join this task, returning true if it completed (possibly exceptionally) before the given timeout elapsed and the current thread has not been interrupted.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return true if this task completed
   * @throws InterruptedException if the current thread was interrupted while waiting
   */
  public boolean quietlyJoin(long timeout, TimeUnit unit);

  /**
   * Tries to join this task, returning true if it completed (possibly exceptionally) before the given timeout elapsed.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return true if this task completed
   */
  public boolean quietlyJoinUninterruptibly(long timeout, TimeUnit unit);

  /**
   * Possibly executes tasks until the pool hosting the current task `is quiescent`.
   */
  public static void helpQuiesce();

  /**
   * Resets the internal bookkeeping state of this task, allowing a subsequent `fork`.
   */
  public void reinitialize();

  /**
   * Returns the pool hosting the current thread, or `null` if the current thread is executing outside of any ForkJoinPool.
   * @return the pool, or `null` if none
   */
  public static ForkJoinPool getPool();

  /**
   * Returns `true` if the current thread is a `ForkJoinWorkerThread` executing as a ForkJoinPool computation.
   * @return `true` if the current thread is a `ForkJoinWorkerThread` executing as a ForkJoinPool computation, or `false` otherwise
   */
  public static boolean inForkJoinPool();

  /**
   * Tries to unschedule this task for execution.
   * @return `true` if unforked
   */
  public boolean tryUnfork();

  /**
   * Returns an estimate of the number of tasks that have been forked by the current worker thread but not yet executed.
   * @return the number of tasks
   */
  public static int getQueuedTaskCount();

  /**
   * Returns an estimate of how many more locally queued tasks are held by the current worker thread than there are other worker threads that might steal them, or zero if this thread is not operating in a ForkJoinPool.
   * @return the surplus number of tasks, which may be negative
   */
  public static int getSurplusQueuedTaskCount();

  /**
   * Returns the result that would be returned by `#join`, even if this task completed abnormally, or `null` if this task is not known to have been completed.
   * @return the result, or `null` if not completed
   */
  public V getRawResult();

  /**
   * Returns the tag for this task.
   * @return the tag for this task
   */
  public short getForkJoinTaskTag();

  /**
   * Atomically sets the tag value for this task and returns the old value.
   * @param newValue the new tag value
   * @return the previous value of the tag
   */
  public short setForkJoinTaskTag(short newValue);

  /**
   * Atomically conditionally sets the tag value for this task.
   * @param expect the expected tag value
   * @param update the new tag value
   * @return `true` if successful; i.e., the current value was equal to `expect` and was changed to `update`.
   */
  public boolean compareAndSetForkJoinTaskTag(short expect, short update);

  /**
   * Returns a new `ForkJoinTask` that performs the `run` method of the given `Runnable` as its action, and returns a null result upon `#join`.
   * @param runnable the runnable action
   * @return the task
   */
  public static ForkJoinTask<?> adapt(Runnable runnable);

  /**
   * Returns a new `ForkJoinTask` that performs the `run` method of the given `Runnable` as its action, and returns the given result upon `#join`.
   * @param runnable the runnable action
   * @param result the result upon completion
   * @return the task
   */
  public static ForkJoinTask<T> adapt(Runnable runnable, T result);

  /**
   * Returns a new `ForkJoinTask` that performs the `call` method of the given `Callable` as its action, and returns its result upon `#join`, translating any checked exceptions encountered into `RuntimeException`.
   * @param callable the callable action
   * @return the task
   */
  public static ForkJoinTask<T> adapt(Callable<? extends T> callable);

  /**
   * Returns a new `ForkJoinTask` that performs the `call` method of the given `Callable` as its action, and returns its result upon `#join`, translating any checked exceptions encountered into `RuntimeException`.
   * @param callable the callable action
   * @return the task
   */
  public static ForkJoinTask<T> adaptInterruptible(Callable<? extends T> callable);

  /**
   * Returns a new `ForkJoinTask` that performs the `run` method of the given `Runnable` as its action, and returns the given result upon `#join`, translating any checked exceptions encountered into `RuntimeException`.
   * @param runnable the runnable action
   * @param result the result upon completion
   * @return the task
   */
  public static ForkJoinTask<T> adaptInterruptible(Runnable runnable, T result);

  /**
   * Returns a new `ForkJoinTask` that performs the `run` method of the given `Runnable` as its action, and returns null upon `#join`, translating any checked exceptions encountered into `RuntimeException`.
   * @param runnable the runnable action
   * @return the task
   */
  public static ForkJoinTask<?> adaptInterruptible(Runnable runnable);
}
