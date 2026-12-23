import java.util.concurrent.ForkJoinPool;

/**
 * An `ExecutorService` for running `ForkJoinTask`s.
 */
public class ForkJoinPool extends AbstractExecutorService, ScheduledExecutorService {

  /**
   * Creates a new ForkJoinWorkerThread.
   */
  public static final ForkJoinWorkerThreadFactory defaultForkJoinWorkerThreadFactory;

  /**
   * Creates a `ForkJoinPool` with parallelism equal to `java.lang.Runtime#availableProcessors`, using defaults for all other parameters (see `#ForkJoinPool(int, ForkJoinWorkerThreadFactory, UncaughtExceptionHandler, boolean, int, int, int, Predicate, long, TimeUnit)`).
   */
  public ForkJoinPool();

  /**
   * Creates a `ForkJoinPool` with the indicated parallelism level, using defaults for all other parameters (see `#ForkJoinPool(int, ForkJoinWorkerThreadFactory, UncaughtExceptionHandler, boolean, int, int, int, Predicate, long, TimeUnit)`).
   * @param parallelism the parallelism level
   * @throws IllegalArgumentException if parallelism less than or equal to zero, or greater than implementation limit
   */
  public ForkJoinPool(int parallelism);

  /**
   * Creates a `ForkJoinPool` with the given parameters (using defaults for others -- see `#ForkJoinPool(int, ForkJoinWorkerThreadFactory, UncaughtExceptionHandler, boolean, int, int, int, Predicate, long, TimeUnit)`).
   * @param parallelism the parallelism level. For default value, use `java.lang.Runtime#availableProcessors`.
   * @param factory the factory for creating new threads. For default value, use `#defaultForkJoinWorkerThreadFactory`.
   * @param handler the handler for internal worker threads that terminate due to unrecoverable errors encountered while executing tasks. For default value, use `null`.
   * @throws IllegalArgumentException if parallelism less than or equal to zero, or greater than implementation limit
   * @throws NullPointerException if the factory is null
   */
  public ForkJoinPool(int parallelism, ForkJoinWorkerThreadFactory factory, UncaughtExceptionHandler handler, boolean asyncMode);

  /**
   * Creates a `ForkJoinPool` with the given parameters.
   * @param parallelism the parallelism level. For default value, use `java.lang.Runtime#availableProcessors`.
   * @param factory the factory for creating new threads. For default value, use `#defaultForkJoinWorkerThreadFactory`.
   * @param handler the handler for internal worker threads that terminate due to unrecoverable errors encountered while executing tasks. For default value, use `null`.
   * @param corePoolSize ignored: used in previous releases of this class but no longer applicable. Using `0` maintains compatibility across releases.
   * @param keepAliveTime the elapsed time since last use before a thread is terminated (and then later replaced if needed). For the default value, use `60, TimeUnit.SECONDS`.
   * @param unit the time unit for the `keepAliveTime` argument
   * @throws IllegalArgumentException if parallelism is less than or equal to zero, or is greater than implementation limit, or if maximumPoolSize is less than parallelism, of if the keepAliveTime is less than or equal to zero.
   * @throws NullPointerException if the factory is null
   */
  public ForkJoinPool(int parallelism, ForkJoinWorkerThreadFactory factory, UncaughtExceptionHandler handler, boolean asyncMode, int corePoolSize, int maximumPoolSize, int minimumRunnable, Predicate<? super ForkJoinPool> saturate, long keepAliveTime, TimeUnit unit);

  /**
   * Returns the common pool instance.
   * @return the common pool instance
   */
  public static ForkJoinPool commonPool();

  /**
   * Performs the given task, returning its result upon completion.
   * @param task the task
   * @return the task's result
   * @throws NullPointerException if the task is null
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   */
  public T invoke(ForkJoinTask<T> task);

  /**
   * Arranges for (asynchronous) execution of the given task.
   * @param task the task
   * @throws NullPointerException if the task is null
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   */
  public void execute(ForkJoinTask<?> task);

  /**
   * Submit `task` for asynchronous execution. Use `submit` when you need to wait for a result.
   */
  public void execute(Runnable task);

  /**
   * Submits a ForkJoinTask for execution.
   * @param task the task to submit
   * @return the task
   * @throws NullPointerException if the task is null
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   */
  public ForkJoinTask<T> submit(ForkJoinTask<T> task);

  /**
   * Submits a value-returning task for execution and returns a Future representing the pending results of the task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public ForkJoinTask<T> submit(Callable<T> task);

  /**
   * Submits a Runnable task for execution and returns a Future representing that task.
   * @param task the task to submit
   * @param result the result to return
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public ForkJoinTask<T> submit(Runnable task, T result);

  /**
   * Submits a Runnable task for execution and returns a Future representing that task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public ForkJoinTask<?> submit(Runnable task);

  /**
   * Submits the given task as if submitted from a non-`ForkJoinTask` client.
   * @return the task
   * @param task the task to submit
   * @throws NullPointerException if the task is null
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   */
  public ForkJoinTask<T> externalSubmit(ForkJoinTask<T> task);

  /**
   * Submits the given task without guaranteeing that it will eventually execute in the absence of available active threads.
   * @param task the task
   * @return the task
   * @throws NullPointerException if the task is null
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   */
  public ForkJoinTask<T> lazySubmit(ForkJoinTask<T> task);

  /**
   * Changes the target parallelism of this pool, controlling the future creation, use, and termination of worker threads.
   * @param size the target parallelism level
   * @return the previous parallelism level.
   * @throws IllegalArgumentException if size is less than 1 or greater than the maximum supported by this pool.
   * @throws UnsupportedOperationException this is the`#commonPool()` and parallelism level was set by System property {@systemProperty java.util.concurrent.ForkJoinPool.common.parallelism}.
   */
  public int setParallelism(int size);

  /**
   * Uninterrupible version of `invokeAll`.
   * @param tasks the collection of tasks
   * @return a list of Futures representing the tasks, in the same sequential order as produced by the iterator for the given task list, each of which has completed
   * @throws NullPointerException if tasks or any of its elements are `null`
   * @throws RejectedExecutionException if any task cannot be scheduled for execution
   */
  public List<Future<T>> invokeAllUninterruptibly(Collection<? extends Callable<T>> tasks);

  /**
   * Executes the given tasks, returning a list of Futures holding their status and results when all complete.
   * @param tasks the collection of tasks
   * @return a list of Futures representing the tasks, in the same sequential order as produced by the iterator for the given task list, each of which has completed
   * @throws InterruptedException if interrupted while waiting, in which case unfinished tasks are cancelled
   * @throws NullPointerException if tasks or any of its elements are `null`
   * @throws RejectedExecutionException if any task cannot be scheduled for execution
   */
  public List<Future<T>> invokeAll(Collection<? extends Callable<T>> tasks);

  /**
   * Executes the given tasks, returning a list of Futures holding their status and results when all complete or the timeout expires, whichever happens first.
   * @param tasks the collection of tasks
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @throws InterruptedException if interrupted while waiting, in which case unfinished tasks are cancelled
   * @throws NullPointerException if tasks, any of its elements, or unit are `null`
   * @throws RejectedExecutionException if any task cannot be scheduled for execution
   */
  public List<Future<T>> invokeAll(Collection<? extends Callable<T>> tasks, long timeout, TimeUnit unit);

  /**
   * Executes the given tasks, returning the result of one that has completed successfully (i.e., without throwing an exception), if any do.
   * @param tasks the collection of tasks
   * @return the result returned by one of the tasks
   * @throws InterruptedException if interrupted while waiting
   * @throws NullPointerException if tasks or any element task subject to execution is `null`
   * @throws IllegalArgumentException if tasks is empty
   * @throws ExecutionException if no task successfully completes
   * @throws RejectedExecutionException if tasks cannot be scheduled for execution
   */
  public T invokeAny(Collection<? extends Callable<T>> tasks);

  /**
   * Executes the given tasks, returning the result of one that has completed successfully (i.e., without throwing an exception), if any do before the given timeout elapses.
   * @param tasks the collection of tasks
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return the result returned by one of the tasks
   * @throws InterruptedException if interrupted while waiting
   * @throws NullPointerException if tasks, or unit, or any element task subject to execution is `null`
   * @throws TimeoutException if the given timeout elapses before any task successfully completes
   * @throws ExecutionException if no task successfully completes
   * @throws RejectedExecutionException if tasks cannot be scheduled for execution
   */
  public T invokeAny(Collection<? extends Callable<T>> tasks, long timeout, TimeUnit unit);

  /**
   * Submits a one-shot task that becomes enabled for execution after the given delay.
   * @param command the task to execute
   * @param delay the time from now to delay execution
   * @param unit the time unit of the delay parameter
   * @return a ForkJoinTask implementing the ScheduledFuture interface, whose `get()` method will return `null` upon normal completion.
   * @throws RejectedExecutionException if the pool is shutdown or submission encounters resource exhaustion.
   * @throws NullPointerException if command or unit is null
   */
  public ScheduledFuture<?> schedule(Runnable command, long delay, TimeUnit unit);

  /**
   * Submits a value-returning one-shot task that becomes enabled for execution after the given delay.
   * @param callable the function to execute
   * @param delay the time from now to delay execution
   * @param unit the time unit of the delay parameter
   * @return a ForkJoinTask implementing the ScheduledFuture interface, whose `get()` method will return the value from the callable upon normal completion.
   * @throws RejectedExecutionException if the pool is shutdown or submission encounters resource exhaustion.
   * @throws NullPointerException if command or unit is null
   */
  public ScheduledFuture<V> schedule(Callable<V> callable, long delay, TimeUnit unit);

  /**
   * Submits a periodic action that becomes enabled for execution first after the given initial delay, and subsequently with the given period; that is, executions will commence after `initialDelay`, then `initialDelay + period`, then `initialDelay + 2 * period`, and so on.
   * @param command the task to execute
   * @param initialDelay the time to delay first execution
   * @param period the period between successive executions
   * @param unit the time unit of the initialDelay and period parameters
   * @return a ForkJoinTask implementing the ScheduledFuture interface. The future's `get()` method will never return normally, and will throw an exception upon task cancellation or abnormal termination of a task execution.
   * @throws RejectedExecutionException if the pool is shutdown or submission encounters resource exhaustion.
   * @throws NullPointerException if command or unit is null
   * @throws IllegalArgumentException if period less than or equal to zero
   */
  public ScheduledFuture<?> scheduleAtFixedRate(Runnable command, long initialDelay, long period, TimeUnit unit);

  /**
   * Submits a periodic action that becomes enabled for execution first after the given initial delay, and subsequently with the given delay between the termination of one execution and the commencement of the next.
   * @param command the task to execute
   * @param initialDelay the time to delay first execution
   * @param delay the delay between the termination of one execution and the commencement of the next
   * @param unit the time unit of the initialDelay and delay parameters
   * @return a ForkJoinTask implementing the ScheduledFuture interface. The future's `get()` method will never return normally, and will throw an exception upon task cancellation or abnormal termination of a task execution.
   * @throws RejectedExecutionException if the pool is shutdown or submission encounters resource exhaustion.
   * @throws NullPointerException if command or unit is null
   * @throws IllegalArgumentException if delay less than or equal to zero
   */
  public ScheduledFuture<?> scheduleWithFixedDelay(Runnable command, long initialDelay, long delay, TimeUnit unit);

  /**
   * Submits a task executing the given function, cancelling the task or performing a given timeoutAction if not completed within the given timeout period.
   * @param callable the function to execute
   * @param timeout the time to wait before cancelling if not completed
   * @param timeoutAction if nonnull, an action to perform on timeout, otherwise the default action is to cancel using `cancel(true)`.
   * @param unit the time unit of the timeout parameter
   * @return a Future that can be used to extract result or cancel
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if callable or unit is null
   */
  public ForkJoinTask<V> submitWithTimeout(Callable<V> callable, long timeout, TimeUnit unit, Consumer<? super ForkJoinTask<V>> timeoutAction);

  /**
   * Arranges that scheduled tasks that are not executing and have not already been enabled for execution will not be executed and will be cancelled upon `#shutdown` (unless this pool is the `#commonPool()` which never shuts down).
   */
  public void cancelDelayedTasksOnShutdown();

  /**
   * Returns the factory used for constructing new workers.
   * @return the factory used for constructing new workers
   */
  public ForkJoinWorkerThreadFactory getFactory();

  /**
   * Returns the handler for internal worker threads that terminate due to unrecoverable errors encountered while executing tasks.
   * @return the handler, or `null` if none
   */
  public UncaughtExceptionHandler getUncaughtExceptionHandler();

  /**
   * Returns the targeted parallelism level of this pool.
   * @return the targeted parallelism level of this pool
   */
  public int getParallelism();

  /**
   * Returns the targeted parallelism level of the common pool.
   * @return the targeted parallelism level of the common pool
   */
  public static int getCommonPoolParallelism();

  /**
   * Returns the number of worker threads that have started but not yet terminated.
   * @return the number of worker threads
   */
  public int getPoolSize();

  /**
   * Returns `true` if this pool uses local first-in-first-out scheduling mode for forked tasks that are never joined.
   * @return `true` if this pool uses async mode
   */
  public boolean getAsyncMode();

  /**
   * Returns an estimate of the number of worker threads that are not blocked waiting to join tasks or for other managed synchronization.
   * @return the number of worker threads
   */
  public int getRunningThreadCount();

  /**
   * Returns an estimate of the number of threads that are currently stealing or executing tasks.
   * @return the number of active threads
   */
  public int getActiveThreadCount();

  /**
   * Returns `true` if all worker threads are currently idle.
   * @return `true` if all threads are currently idle
   */
  public boolean isQuiescent();

  /**
   * Returns an estimate of the total number of completed tasks that were executed by a thread other than their submitter.
   * @return the number of steals
   */
  public long getStealCount();

  /**
   * Returns an estimate of the total number of tasks currently held in queues by worker threads (but not including tasks submitted to the pool that have not begun executing).
   * @return the number of queued tasks
   */
  public long getQueuedTaskCount();

  /**
   * Returns an estimate of the number of tasks submitted to this pool that have not yet begun executing.
   * @return the number of queued submissions
   */
  public int getQueuedSubmissionCount();

  /**
   * Returns an estimate of the number of delayed (including periodic) tasks scheduled in this pool that are not yet ready to submit for execution.
   * @return an estimate of the number of delayed tasks
   */
  public long getDelayedTaskCount();

  /**
   * Returns `true` if there are any tasks submitted to this pool that have not yet begun executing.
   * @return `true` if there are any queued submissions
   */
  public boolean hasQueuedSubmissions();

  /**
   * Returns a string identifying this pool, as well as its state, including indications of run state, parallelism level, and worker and task counts.
   * @return a string identifying this pool, as well as its state
   */
  public String toString();

  /**
   * Possibly initiates an orderly shutdown in which previously submitted tasks are executed, but no new tasks will be accepted.
   */
  public void shutdown();

  /**
   * Possibly attempts to cancel and/or stop all tasks, and reject all subsequently submitted tasks.
   * @return an empty list
   */
  public List<Runnable> shutdownNow();

  /**
   * Returns `true` if all tasks have completed following shut down.
   * @return `true` if all tasks have completed following shut down
   */
  public boolean isTerminated();

  /**
   * Returns `true` if the process of termination has commenced but not yet completed.
   * @return `true` if terminating but not yet terminated
   */
  public boolean isTerminating();

  /**
   * Returns `true` if this pool has been shut down.
   * @return `true` if this pool has been shut down
   */
  public boolean isShutdown();

  /**
   * Blocks until all tasks have completed execution after a shutdown request, or the timeout occurs, or the current thread is interrupted, whichever happens first.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return `true` if this executor terminated and `false` if the timeout elapsed before termination
   * @throws InterruptedException if interrupted while waiting
   */
  public boolean awaitTermination(long timeout, TimeUnit unit);

  /**
   * If called by a ForkJoinTask operating in this pool, equivalent in effect to `ForkJoinTask#helpQuiesce`.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return `true` if quiescent; `false` if the timeout elapsed.
   */
  public boolean awaitQuiescence(long timeout, TimeUnit unit);

  /**
   * Unless this is the `#commonPool()`, initiates an orderly shutdown in which previously submitted tasks are executed, but no new tasks will be accepted, and waits until all tasks have completed execution and the executor has terminated.
   */
  public void close();

  /**
   * Runs the given possibly blocking task.
   * @param blocker the blocker task
   * @throws InterruptedException if `blocker.block()` did so
   */
  public static void managedBlock(ManagedBlocker blocker);
}
