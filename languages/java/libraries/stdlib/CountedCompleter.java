import java.util.concurrent.CountedCompleter;

/**
 * A `ForkJoinTask` with a completion action performed when triggered and there are no remaining pending actions.
 */
public class CountedCompleter extends ForkJoinTask {

  /**
   * The main computation performed by this task.
   */
  public void compute();

  /**
   * Performs an action when method `#tryComplete` is invoked and the pending count is zero, or when the unconditional method `#complete` is invoked.
   * @param caller the task invoking this method (which may be this task itself)
   */
  public void onCompletion(CountedCompleter<?> caller);

  /**
   * Performs an action when method `#completeExceptionally(Throwable)` is invoked or method `#compute` throws an exception, and this task has not already otherwise completed normally.
   * @param ex the exception
   * @param caller the task invoking this method (which may be this task itself)
   * @return `true` if this exception should be propagated to this task's completer, if one exists
   */
  public boolean onExceptionalCompletion(Throwable ex, CountedCompleter<?> caller);

  /**
   * Returns the completer established in this task's constructor, or `null` if none.
   * @return the completer
   */
  public CountedCompleter<?> getCompleter();

  /**
   * Returns the current pending count.
   * @return the current pending count
   */
  public int getPendingCount();

  /**
   * Sets the pending count to the given value.
   * @param count the count
   */
  public void setPendingCount(int count);

  /**
   * Adds (atomically) the given value to the pending count.
   * @param delta the value to add
   */
  public void addToPendingCount(int delta);

  /**
   * Sets (atomically) the pending count to the given count only if it currently holds the given expected value.
   * @param expected the expected value
   * @param count the new value
   * @return `true` if successful
   */
  public boolean compareAndSetPendingCount(int expected, int count);

  /**
   * If the pending count is nonzero, (atomically) decrements it.
   * @return the initial (undecremented) pending count holding on entry to this method
   */
  public int decrementPendingCountUnlessZero();

  /**
   * Returns the root of the current computation; i.e., this task if it has no completer, else its completer's root.
   * @return the root of the current computation
   */
  public CountedCompleter<?> getRoot();

  /**
   * If the pending count is nonzero, decrements the count; otherwise invokes `#onCompletion(CountedCompleter)` and then similarly tries to complete this task's completer, if one exists, else marks this task as complete.
   */
  public void tryComplete();

  /**
   * Equivalent to `#tryComplete` but does not invoke `#onCompletion(CountedCompleter)` along the completion path: If the pending count is nonzero, decrements the count; otherwise, similarly tries to complete this task's completer, if one exists, else marks this task as complete.
   */
  public void propagateCompletion();

  /**
   * Regardless of pending count, invokes `#onCompletion(CountedCompleter)`, marks this task as complete and further triggers `#tryComplete` on this task's completer, if one exists.
   * @param rawResult the raw result
   */
  public void complete(T rawResult);

  /**
   * If this task's pending count is zero, returns this task; otherwise decrements its pending count and returns `null`.
   * @return this task, if pending count was zero, else `null`
   */
  public CountedCompleter<?> firstComplete();

  /**
   * If this task does not have a completer, invokes `ForkJoinTask#quietlyComplete` and returns `null`.
   * @return the completer, or `null` if none
   */
  public CountedCompleter<?> nextComplete();

  /**
   * Equivalent to `getRoot().quietlyComplete()`.
   */
  public void quietlyCompleteRoot();

  /**
   * If this task has not completed, attempts to process at most the given number of other unprocessed tasks for which this task is on the completion path, if any are known to exist.
   * @param maxTasks the maximum number of tasks to process. If less than or equal to zero, then no tasks are processed.
   */
  public void helpComplete(int maxTasks);

  /**
   * Returns the result of the computation.
   * @return the result of the computation
   */
  public T getRawResult();
}
