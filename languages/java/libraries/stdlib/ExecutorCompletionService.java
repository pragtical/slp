import java.util.concurrent.ExecutorCompletionService;

/**
 * A `CompletionService` that uses a supplied `Executor` to execute tasks.
 */
public class ExecutorCompletionService extends CompletionService {

  /**
   * Creates an ExecutorCompletionService using the supplied executor for base task execution and a `LinkedBlockingQueue` as a completion queue.
   * @param executor the executor to use
   * @throws NullPointerException if executor is `null`
   */
  public ExecutorCompletionService(Executor executor);

  /**
   * Creates an ExecutorCompletionService using the supplied executor for base task execution and the supplied queue as its completion queue.
   * @param executor the executor to use
   * @param completionQueue the queue to use as the completion queue normally one dedicated for use by this service. This queue is treated as unbounded -- failed attempted `Queue.add` operations for completed tasks cause them not to be retrievable.
   * @throws NullPointerException if executor or completionQueue are `null`
   */
  public ExecutorCompletionService(Executor executor, BlockingQueue<Future<V>> completionQueue);

  /**
   * Submits a value-returning task for execution and returns a Future representing the pending results of the task.
   * @param task the task to submit
   * @return a Future representing pending completion of the task
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<V> submit(Callable<V> task);

  /**
   * Submits a Runnable task for execution and returns a Future representing that task.
   * @param task the task to submit
   * @param result the result to return upon successful completion
   * @return a Future representing pending completion of the task, and whose `get()` method will return the given result value upon completion
   * @throws RejectedExecutionException if the task cannot be scheduled for execution
   * @throws NullPointerException if the task is null
   */
  public Future<V> submit(Runnable task, V result);

  /**
   * Retrieves and removes the Future representing the next completed task, waiting if none are yet present.
   * @return the Future representing the next completed task
   * @throws InterruptedException if interrupted while waiting
   */
  public Future<V> take();

  /**
   * Retrieves and removes the Future representing the next completed task, or `null` if none are present.
   * @return the Future representing the next completed task, or `null` if none are present
   */
  public Future<V> poll();

  /**
   * Retrieves and removes the Future representing the next completed task, waiting if necessary up to the specified wait time if none are yet present.
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return the Future representing the next completed task or `null` if the specified waiting time elapses before one is present
   * @throws InterruptedException if interrupted while waiting
   */
  public Future<V> poll(long timeout, TimeUnit unit);
}
