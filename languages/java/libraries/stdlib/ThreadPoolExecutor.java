import java.util.concurrent.ThreadPoolExecutor;

/**
 * An `ExecutorService` that executes each submitted task using one of possibly several pooled threads, normally configured using `Executors` factory methods.
 */
public class ThreadPoolExecutor extends AbstractExecutorService {

  /**
   * Creates a new `ThreadPoolExecutor` with the given initial parameters, the `default thread factory` and the `default rejected execution handler`.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param maximumPoolSize the maximum number of threads to allow in the pool
   * @param keepAliveTime when the number of threads is greater than the core, this is the maximum time that excess idle threads will wait for new tasks before terminating.
   * @param unit the time unit for the `keepAliveTime` argument
   * @param workQueue the queue to use for holding tasks before they are executed. This queue will hold only the `Runnable` tasks submitted by the `execute` method.
   * @throws IllegalArgumentException if one of the following holds:<br> `corePoolSize < 0`<br> `keepAliveTime < 0`<br> `maximumPoolSize <= 0`<br> `maximumPoolSize < corePoolSize`
   * @throws NullPointerException if `workQueue` is null
   */
  public ThreadPoolExecutor(int corePoolSize, int maximumPoolSize, long keepAliveTime, TimeUnit unit, BlockingQueue<Runnable> workQueue);

  /**
   * Creates a new `ThreadPoolExecutor` with the given initial parameters and the `default rejected execution handler`.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param maximumPoolSize the maximum number of threads to allow in the pool
   * @param keepAliveTime when the number of threads is greater than the core, this is the maximum time that excess idle threads will wait for new tasks before terminating.
   * @param unit the time unit for the `keepAliveTime` argument
   * @param workQueue the queue to use for holding tasks before they are executed. This queue will hold only the `Runnable` tasks submitted by the `execute` method.
   * @param threadFactory the factory to use when the executor creates a new thread
   * @throws IllegalArgumentException if one of the following holds:<br> `corePoolSize < 0`<br> `keepAliveTime < 0`<br> `maximumPoolSize <= 0`<br> `maximumPoolSize < corePoolSize`
   * @throws NullPointerException if `workQueue` or `threadFactory` is null
   */
  public ThreadPoolExecutor(int corePoolSize, int maximumPoolSize, long keepAliveTime, TimeUnit unit, BlockingQueue<Runnable> workQueue, ThreadFactory threadFactory);

  /**
   * Creates a new `ThreadPoolExecutor` with the given initial parameters and the `default thread factory`.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param maximumPoolSize the maximum number of threads to allow in the pool
   * @param keepAliveTime when the number of threads is greater than the core, this is the maximum time that excess idle threads will wait for new tasks before terminating.
   * @param unit the time unit for the `keepAliveTime` argument
   * @param workQueue the queue to use for holding tasks before they are executed. This queue will hold only the `Runnable` tasks submitted by the `execute` method.
   * @param handler the handler to use when execution is blocked because the thread bounds and queue capacities are reached
   * @throws IllegalArgumentException if one of the following holds:<br> `corePoolSize < 0`<br> `keepAliveTime < 0`<br> `maximumPoolSize <= 0`<br> `maximumPoolSize < corePoolSize`
   * @throws NullPointerException if `workQueue` or `handler` is null
   */
  public ThreadPoolExecutor(int corePoolSize, int maximumPoolSize, long keepAliveTime, TimeUnit unit, BlockingQueue<Runnable> workQueue, RejectedExecutionHandler handler);

  /**
   * Creates a new `ThreadPoolExecutor` with the given initial parameters.
   * @param corePoolSize the number of threads to keep in the pool, even if they are idle, unless `allowCoreThreadTimeOut` is set
   * @param maximumPoolSize the maximum number of threads to allow in the pool
   * @param keepAliveTime when the number of threads is greater than the core, this is the maximum time that excess idle threads will wait for new tasks before terminating.
   * @param unit the time unit for the `keepAliveTime` argument
   * @param workQueue the queue to use for holding tasks before they are executed. This queue will hold only the `Runnable` tasks submitted by the `execute` method.
   * @param threadFactory the factory to use when the executor creates a new thread
   * @param handler the handler to use when execution is blocked because the thread bounds and queue capacities are reached
   * @throws IllegalArgumentException if one of the following holds:<br> `corePoolSize < 0`<br> `keepAliveTime < 0`<br> `maximumPoolSize <= 0`<br> `maximumPoolSize < corePoolSize`
   * @throws NullPointerException if `workQueue` or `threadFactory` or `handler` is null
   */
  public ThreadPoolExecutor(int corePoolSize, int maximumPoolSize, long keepAliveTime, TimeUnit unit, BlockingQueue<Runnable> workQueue, ThreadFactory threadFactory, RejectedExecutionHandler handler);

  /**
   * Executes the given task sometime in the future.
   * @param command the task to execute
   * @throws RejectedExecutionException at discretion of `RejectedExecutionHandler`, if the task cannot be accepted for execution
   * @throws NullPointerException if `command` is null
   */
  public void execute(Runnable command);

  /**
   * Initiates an orderly shutdown in which previously submitted tasks are executed, but no new tasks will be accepted.
   */
  public void shutdown();

  /**
   * Attempts to stop all actively executing tasks, halts the processing of waiting tasks, and returns a list of the tasks that were awaiting execution.
   */
  public List<Runnable> shutdownNow();

  /**
   * Returns `true` if this executor has been shut down.
   * @return `true` if this executor has been shut down
   */
  public boolean isShutdown();

  /**
   * Returns true if this executor is in the process of terminating after `#shutdown` or `#shutdownNow` but has not completely terminated.
   * @return `true` if terminating but not yet terminated
   */
  public boolean isTerminating();

  /**
   * Returns `true` if all tasks have completed following shut down.
   * @return `true` if all tasks have completed following shut down
   */
  public boolean isTerminated();

  /**
   * Blocks until all tasks have completed execution after a shutdown request, or the timeout occurs, or the current thread is interrupted, whichever happens first.
   * @param timeout the maximum time to wait
   * @param unit the time unit of the timeout argument
   * @return `true` if this executor terminated and `false` if the timeout elapsed before termination
   * @throws InterruptedException if interrupted while waiting
   */
  public boolean awaitTermination(long timeout, TimeUnit unit);

  /**
   * Sets the thread factory used to create new threads.
   * @param threadFactory the new thread factory
   * @throws NullPointerException if threadFactory is null
   */
  public void setThreadFactory(ThreadFactory threadFactory);

  /**
   * Returns the thread factory used to create new threads.
   * @return the current thread factory
   */
  public ThreadFactory getThreadFactory();

  /**
   * Sets a new handler for unexecutable tasks.
   * @param handler the new handler
   * @throws NullPointerException if handler is null
   */
  public void setRejectedExecutionHandler(RejectedExecutionHandler handler);

  /**
   * Returns the current handler for unexecutable tasks.
   * @return the current handler
   */
  public RejectedExecutionHandler getRejectedExecutionHandler();

  /**
   * Sets the core number of threads.
   * @param corePoolSize the new core size
   * @throws IllegalArgumentException if `corePoolSize < 0` or `corePoolSize` is greater than the `maximum pool size`
   */
  public void setCorePoolSize(int corePoolSize);

  /**
   * Returns the core number of threads.
   * @return the core number of threads
   */
  public int getCorePoolSize();

  /**
   * Starts a core thread, causing it to idly wait for work.
   * @return `true` if a thread was started
   */
  public boolean prestartCoreThread();

  /**
   * Starts all core threads, causing them to idly wait for work.
   * @return the number of threads started
   */
  public int prestartAllCoreThreads();

  /**
   * Returns true if this pool allows core threads to time out and terminate if no tasks arrive within the keepAlive time, being replaced if needed when new tasks arrive.
   * @return `true` if core threads are allowed to time out, else `false`
   */
  public boolean allowsCoreThreadTimeOut();

  /**
   * Sets the policy governing whether core threads may time out and terminate if no tasks arrive within the keep-alive time, being replaced if needed when new tasks arrive.
   * @param value `true` if should time out, else `false`
   * @throws IllegalArgumentException if value is `true` and the current keep-alive time is not greater than zero
   */
  public void allowCoreThreadTimeOut(boolean value);

  /**
   * Sets the maximum allowed number of threads.
   * @param maximumPoolSize the new maximum
   * @throws IllegalArgumentException if the new maximum is less than or equal to zero, or less than the `core pool size`
   */
  public void setMaximumPoolSize(int maximumPoolSize);

  /**
   * Returns the maximum allowed number of threads.
   * @return the maximum allowed number of threads
   */
  public int getMaximumPoolSize();

  /**
   * Sets the thread keep-alive time, which is the amount of time that threads may remain idle before being terminated.
   * @param time the time to wait. A time value of zero will cause excess threads to terminate immediately after executing tasks.
   * @param unit the time unit of the `time` argument
   * @throws IllegalArgumentException if `time` less than zero or if `time` is zero and `allowsCoreThreadTimeOut`
   */
  public void setKeepAliveTime(long time, TimeUnit unit);

  /**
   * Returns the thread keep-alive time, which is the amount of time that threads may remain idle before being terminated.
   * @param unit the desired time unit of the result
   * @return the time limit
   */
  public long getKeepAliveTime(TimeUnit unit);

  /**
   * Returns the task queue used by this executor.
   * @return the task queue
   */
  public BlockingQueue<Runnable> getQueue();

  /**
   * Removes this task from the executor's internal queue if it is present, thus causing it not to be run if it has not already started.
   * @param task the task to remove
   * @return `true` if the task was removed
   */
  public boolean remove(Runnable task);

  /**
   * Tries to remove from the work queue all `Future` tasks that have been cancelled.
   */
  public void purge();

  /**
   * Returns the current number of threads in the pool.
   * @return the number of threads
   */
  public int getPoolSize();

  /**
   * Returns the approximate number of threads that are actively executing tasks.
   * @return the number of threads
   */
  public int getActiveCount();

  /**
   * Returns the largest number of threads that have ever simultaneously been in the pool.
   * @return the number of threads
   */
  public int getLargestPoolSize();

  /**
   * Returns the approximate total number of tasks that have ever been scheduled for execution.
   * @return the number of tasks
   */
  public long getTaskCount();

  /**
   * Returns the approximate total number of tasks that have completed execution.
   * @return the number of tasks
   */
  public long getCompletedTaskCount();

  /**
   * Returns a string identifying this pool, as well as its state, including indications of run state and estimated worker and task counts.
   * @return a string identifying this pool, as well as its state
   */
  public String toString();
}
