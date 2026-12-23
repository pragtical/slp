import java.util.concurrent.StructuredTaskScope;

/**
 * An API for structured concurrency.
 */
public interface StructuredTaskScope extends AutoCloseable {

  /**
   * Opens a new `StructuredTaskScope` that uses the given `Joiner` object and the `Configuration` that is the result of applying the given operator to the `default configuration`.
   * @param joiner the Joiner
   * @param configOperator the operator to produce the configuration
   * @return a new scope
   */
  public static StructuredTaskScope<T, R, R_X> open(Joiner<? super T, ? extends R, R_X> joiner, UnaryOperator<Configuration> configOperator);

  /**
   * Opens a new `StructuredTaskScope` that uses the given `Joiner` object.
   * @param joiner the Joiner
   * @return a new scope
   */
  public static StructuredTaskScope<T, R, R_X> open(Joiner<? super T, ? extends R, R_X> joiner);

  /**
   * Opens a new `StructuredTaskScope` that uses the `Configuration` that is the result of applying the given operator to the `default configuration`.
   * @param configOperator the operator to produce the configuration
   * @return a new scope
   */
  public static StructuredTaskScope<T, Void, ExecutionException> open(UnaryOperator<Configuration> configOperator);

  /**
   * Opens a new `StructuredTaskScope` where `#join()` waits for all subtasks to succeed or any subtask to fail.
   * @return a new scope
   */
  public static StructuredTaskScope<T, Void, ExecutionException> open();

  /**
   * Forks a subtask by starting a new thread in this scope to execute a value-returning method.
   * @param task the value-returning task for the thread to execute
   * @return the subtask
   * @throws WrongThreadException if the current thread is not the scope owner
   * @throws IllegalStateException if the owner has already `joined` or the scope is closed
   * @throws StructureViolationException if the current scoped value bindings are not the same as when the scope was created
   * @throws RejectedExecutionException if the thread factory rejected creating a thread to execute the subtask
   */
  public Subtask<U> fork(Callable<? extends U> task);

  /**
   * Forks a subtask by starting a new thread in this scope to execute a method that does not return a result.
   * @param task the task for the thread to execute
   * @return the subtask
   * @throws WrongThreadException if the current thread is not the scope owner
   * @throws IllegalStateException if the owner has already `joined` or the scope is closed
   * @throws StructureViolationException if the current scoped value bindings are not the same as when the scope was created
   * @throws RejectedExecutionException if the thread factory rejected creating a thread to execute the subtask
   */
  public Subtask<U> fork(Runnable task);

  /**
   * Returns a result, or throws, after waiting for all subtasks to complete or the scope to be `cancelled`.
   * @return the result
   * @throws WrongThreadException if the current thread is not the scope owner
   * @throws IllegalStateException if already joined or this scope is closed
   * @throws R_X when the outcome is an exception
   * @throws InterruptedException if the current thread is `interrupted` while waiting or this method is invoked with the current thread's `interrupted status` set. The current thread's interrupted status is cleared when this exception is thrown.
   */
  public R join();

  /**
   * {@return `true` if this scope is `cancelled` or in the process of being cancelled, otherwise `false`}
   */
  public boolean isCancelled();

  /**
   * Closes this scope.
   * @throws IllegalStateException thrown after closing the scope if the scope owner did not attempt to join after forking
   * @throws WrongThreadException if the current thread is not the scope owner
   * @throws StructureViolationException if a structure violation was detected
   */
  public void close();
}
